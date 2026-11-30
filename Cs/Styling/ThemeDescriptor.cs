using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using LinCtrlDesktop.Cs.Services;
using LinCtrlDesktop.Cs.Styling.Defaults;
using LinCtrlDesktop.Cs.Styling.Models.Elements;
using LinCtrlDesktop.Cs.Styling.Models.Types;
using LinCtrlDesktop.Cs.Styling.Utilities;
using LinCtrlDesktop.Cs.Utilities;
using System.ComponentModel;
using Qt.Quick;

namespace LinCtrlDesktop.Cs.Styling.Models
{
    [QmlElement]
    public partial class ThemeDescriptor : ViewModelBase
    {
        private const string _defaultThemePath = "themes/dark.json";

        [ObservableProperty]
        private ThemeManifest _source;
        private ThemeDefaults _defaults;
        [ObservableProperty]
        private AppButtonStyle _button = null!;
        private Theme _selectedTheme;

        public ThemeDescriptor()
        {
            _source = LoadManifest();
            _source.PropertyChanged += SourcePropertyChanged;

            _defaults = CreateDefaults();
            UpdateDefaults();

            CreateStyles();

            var appData = AppDataService.Instance.AppData;
            _selectedTheme = appData.Theme;
            _selectedTheme.PropertyChanged += ThemePropertyChanged;
            appData.PropertyChanged += AppDataPropertyChanged;
        }

        partial void OnSourceChanging(ThemeManifest? oldValue, ThemeManifest newValue)
            => oldValue!.PropertyChanged -= SourcePropertyChanged;

        partial void OnSourceChanged(ThemeManifest value)
        {
            value.PropertyChanged += SourcePropertyChanged;
            RebuildStyles();
        }

        partial void OnButtonChanging(AppButtonStyle? oldValue, AppButtonStyle newValue)
        {
            if (oldValue is not null)
                oldValue.PropertyChanged -= ButtonPropertyChanged;
        }

        partial void OnButtonChanged(AppButtonStyle value)
            => value.PropertyChanged += ButtonPropertyChanged;

        public void Detach()
        {
            Source.PropertyChanged -= SourcePropertyChanged;
            Button.PropertyChanged -= ButtonPropertyChanged;
            _selectedTheme.PropertyChanged -= ThemePropertyChanged;
            AppDataService.Instance.AppData.PropertyChanged -= AppDataPropertyChanged;
        }

        private void AppDataPropertyChanged(object? sender, PropertyChangedEventArgs e)
        {
            if (e.PropertyName != nameof(AppData.Theme) ||
                sender is not AppData appData ||
                ReferenceEquals(_selectedTheme, appData.Theme))
                return;

            _selectedTheme.PropertyChanged -= ThemePropertyChanged;
            _selectedTheme = appData.Theme;
            _selectedTheme.PropertyChanged += ThemePropertyChanged;
            Source = LoadManifest();
        }

        private void ThemePropertyChanged(object? sender, PropertyChangedEventArgs e)
        {
            if (e.PropertyName == nameof(Theme.Source))
                Source = LoadManifest();
        }

        private void SourcePropertyChanged(object? sender, PropertyChangedEventArgs e)
            => RebuildStyles();

        private void ButtonPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Button));

        // THEME LOADING

        private static ThemeManifest LoadManifest()
        {
            var path = Path.Combine(
                AppContext.BaseDirectory,
                AppDataService.Instance.AppData.Theme.Source);

            if (!File.Exists(path))
            {
                path = Path.Combine(
                    AppContext.BaseDirectory,
                    _defaultThemePath);
            }

            var manifest = File.Exists(path)
                ? Json.Deserialize<ThemeManifest>(File.ReadAllText(path)) ?? new()
                : new ThemeManifest();

            manifest.NormalizeOptionalColors();
            return manifest;
        }

        // THEME REBUILDING

        private void RebuildStyles()
        {
            _defaults = CreateDefaults();
            UpdateDefaults();

            CreateStyles();

            NotifyStylesChanged();
            OnPropertyChanged(nameof(Source));
        }

        private void UpdateDefaults()
        {
            ZeroPadding = _defaults.Padding.Zero;
            ButtonPadding = _defaults.Padding.Button;
            IconPadding = _defaults.Padding.Icon;
            CardPadding = _defaults.Padding.Card;
            InputPadding = _defaults.Padding.Input;
            PopupPadding = _defaults.Padding.Popup;
            ZeroBorder = _defaults.Border.Zero;
            NormalBorder = _defaults.Border.Basic(Source.BorderColor);
            HoverBorder = _defaults.Border.Hover(Source.HoverColor);
            ActiveBorder = _defaults.Border.Active(Source.ActiveColor);
            NormalFont = CreateFont(Source.ForegroundColor);
            MutedFont = CreateFont(Source.MutedColor);
            DisabledFont = CreateFont(Source.DisabledColor);
            AlternativeFont = CreateFont(Source.AlternativeForegroundColor);
            IconFont = new(Source.IconSize, Source.IconsFontFamily,
                Source.ForegroundColor, FontWeight.Normal);
        }

        private ThemeDefaults CreateDefaults()
            => new(1, "transparent", Source.BorderRadius);

        [ObservableProperty]
        private Padding _zeroPadding = null!;

        [ObservableProperty]
        private Padding _buttonPadding = null!;

        [ObservableProperty]
        private Padding _iconPadding = null!;

        [ObservableProperty]
        private Padding _cardPadding = null!;

        [ObservableProperty]
        private Padding _inputPadding = null!;

        [ObservableProperty]
        private Padding _popupPadding = null!;

        [ObservableProperty]
        private Border _zeroBorder = null!;

        [ObservableProperty]
        private Border _normalBorder = null!;

        [ObservableProperty]
        private Border _hoverBorder = null!;

        [ObservableProperty]
        private Border _activeBorder = null!;

        [ObservableProperty]
        private FontStyle _normalFont = null!;

        [ObservableProperty]
        private FontStyle _mutedFont = null!;

        [ObservableProperty]
        private FontStyle _disabledFont = null!;

        [ObservableProperty]
        private FontStyle _alternativeFont = null!;

        [ObservableProperty]
        private FontStyle _iconFont = null!;

        private FontStyle CreateFont(string color)
            => new(
                Source.FontSize,
                Source.FontFamily,
                color,
                FontWeight.Normal);

        // BUTTON GENERATION

        private AppButtonStyleFactory CreateButtonFactory()
        {
            return new AppButtonStyleFactory()
                .Insets(ButtonPadding)
                .DisabledFontColor(Source.DisabledColor)
                .Effects(
                    Source.HoverEffect,
                    Source.ActiveEffect,
                    Source.DisabledEffect);
        }

        private AppButtonStyle CreateButtonStyles()
        {
            return new AppButtonStyle
            {
                Normal = CreateNormalButtonStyles(),
                Outline = CreateSemanticButtonStyles(true)
            };
        }

        private SemanticStyle<ComponentStyleStates> CreateNormalButtonStyles()
        {
            var basicBorder = new Border(
                0, Source.TransparentColor, Source.BorderRadius);
            var outlinedBorder = new Border(
                1, Source.BorderColor, Source.BorderRadius);

            ComponentStyleStates Basic()
                => CreateNormalButton(
                    Source.TransparentColor, false, basicBorder,
                    MutedFont, NormalFont);

            ComponentStyleStates Filled(string color, FontStyle? font = null)
            {
                font ??= CreateFont(ColorConverter.Contrast(color));
                return CreateNormalButton(color, true, basicBorder, font, font);
            }

            return new()
            {
                Basic = Basic(),
                Primary = Filled(Source.PrimaryColor, AlternativeFont),
                Secondary = CreateNormalButton(
                    Source.SurfaceColor, false, outlinedBorder,
                    NormalFont, NormalFont),
                Muted = Basic(),
                Danger = Filled(Source.DangerColor),
                Success = Filled(Source.SuccessColor),
                Information = Filled(Source.InformationColor),
                Warning = Filled(Source.WarningColor)
            };
        }

        private ComponentStyleStates CreateNormalButton(
            string fill,
            bool filled,
            Border border,
            FontStyle normalFont,
            FontStyle hoverFont)
        {
            return new()
            {
                Basic = CreateComponent(fill, ButtonPadding, border, normalFont),
                Hover = CreateComponent(
                    filled
                        ? ColorConverter.Lighter(fill, Source.HoverEffect)
                        : Source.HoverColor,
                    ButtonPadding, border, hoverFont),
                Active = CreateComponent(
                    filled
                        ? ColorConverter.Darker(fill, Math.Abs(Source.ActiveEffect))
                        : Source.ActiveColor,
                    ButtonPadding, border, hoverFont),
                Disabled = CreateComponent(
                    ColorConverter.Alpha(fill, Source.DisabledEffect),
                    ButtonPadding, border,
                    new FontStyle(
                        normalFont.PixelSize,
                        normalFont.Family,
                        Source.DisabledColor,
                        normalFont.Weigth))
            };
        }

        private SemanticStyle<ComponentStyleStates>
            CreateSemanticButtonStyles(bool outline)
        {
            return new()
            {
                Basic = CreateButton(Source.SurfaceColor, outline, NormalFont),
                Primary = CreateButton(Source.PrimaryColor, outline),
                Secondary = CreateButton(Source.BorderColor, outline),
                Muted = CreateButton(Source.MutedColor, outline),
                Danger = CreateButton(Source.DangerColor, outline),
                Success = CreateButton(Source.SuccessColor, outline),
                Information = CreateButton(Source.InformationColor, outline),
                Warning = CreateButton(Source.WarningColor, outline)
            };
        }

        private ComponentStyleStates CreateButton(
            string color,
            bool outline,
            FontStyle? font = null)
        {
            font ??= AlternativeFont;

            return CreateButtonFactory()
                .Fill(color)
                .Outline(
                    new Border(0, Source.TransparentColor, Source.BorderRadius),
                    outline)
                .Fonts(font, font, font)
                .Build();
        }

    }
}
