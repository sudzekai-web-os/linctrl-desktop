using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Styling.Defaults;
using LinCtrlDesktop.Cs.Styling.Models.Elements;
using LinCtrlDesktop.Cs.Styling.Models.Types;
using LinCtrlDesktop.Cs.Utilities;

namespace LinCtrlDesktop.Cs.Styling.Models
{
    public partial class ThemeDescriptor
    {
        [ObservableProperty]
        private AppTextStyle _text = null!;

        [ObservableProperty]
        private AppIconTextStyle _iconText = null!;

        [ObservableProperty]
        private AppIconButton _iconButton = null!;

        [ObservableProperty]
        private AppCardStyle _card = null!;

        [ObservableProperty]
        private AppTextFieldStyle _textInput = null!;

        [ObservableProperty]
        private AppComboBoxStyle _comboBox = null!;

        [ObservableProperty]
        private AppPopupStyle _popup = null!;

        private void CreateStyles()
        {
            Text = CreateTextStyles<AppTextStyle>(false);
            IconText = CreateTextStyles<AppIconTextStyle>(true);
            Button = CreateButtonStyles();
            IconButton = CreateIconButtonStyles();
            Card = CreateCardStyles();
            TextInput = CreateFieldStyles<AppTextFieldStyle>(false);
            ComboBox = CreateFieldStyles<AppComboBoxStyle>(true);
            Popup = CreatePopupStyles();
        }

        private void NotifyStylesChanged()
        {
            OnPropertyChanged(nameof(Button));
            OnPropertyChanged(nameof(Text));
            OnPropertyChanged(nameof(IconText));
            OnPropertyChanged(nameof(IconButton));
            OnPropertyChanged(nameof(Card));
            OnPropertyChanged(nameof(TextInput));
            OnPropertyChanged(nameof(ComboBox));
            OnPropertyChanged(nameof(Popup));
        }

        private T CreateTextStyles<T>(bool icon)
            where T : SemanticTextStyle, new()
        {
            var size = icon ? Source.IconSize : Source.FontSize;
            var family = icon ? Source.IconsFontFamily : Source.FontFamily;
            var offset = icon ? 5 : 0;

            FontStyle Font(string color, int? pixelSize = null, int weight = FontWeight.Normal)
                => new(pixelSize ?? size, family, color, weight);

            return new T
            {
                Basic = Font(Source.ForegroundColor),
                Primary = Font(Source.PrimaryColor),
                Secondary = Font(Source.ForegroundColor),
                Muted = Font(Source.MutedColor),
                Danger = Font(Source.DangerColor),
                Success = Font(Source.SuccessColor),
                Information = Font(Source.InformationColor),
                Warning = Font(Source.WarningColor),
                Heading = Font(Source.ForegroundColor, Source.HeadingSize + offset, FontWeight.Bold),
                SubHeading = Font(Source.ForegroundColor, Source.SubheadingSize + offset, FontWeight.DemiBold),
                Caption = Font(Source.MutedColor, Source.CaptionSize + offset)
            };
        }

        private AppIconButton CreateIconButtonStyles()
        {
            var border = Button.Normal.Basic.Basic.Border;

            ComponentStyleStates Create(FontStyle normalFont, FontStyle hoverFont)
                => new()
                {
                    Basic = CreateComponent(
                        Source.TransparentColor, IconPadding, border, normalFont),
                    Hover = CreateComponent(
                        Source.HoverColor, IconPadding, border, hoverFont),
                    Active = CreateComponent(
                        Source.ActiveColor, IconPadding, border, hoverFont),
                    Disabled = CreateComponent(
                        Source.TransparentColor, IconPadding, border,
                        new FontStyle(
                            normalFont.PixelSize,
                            normalFont.Family,
                            Source.DisabledColor,
                            normalFont.Weigth))
                };

            return new()
            {
                Basic = Create(IconText.Muted, IconText.Basic),
                Primary = Create(IconText.Primary, IconText.Primary),
                Secondary = Create(IconText.Secondary, IconText.Secondary),
                Muted = Create(IconText.Muted, IconText.Basic),
                Danger = Create(IconText.Danger, IconText.Danger),
                Success = Create(IconText.Success, IconText.Success),
                Information = Create(IconText.Information, IconText.Information),
                Warning = Create(IconText.Warning, IconText.Warning)
            };
        }

        private AppCardStyle CreateCardStyles()
        {
            var basicBorder = new Border(
                0, Source.TransparentColor, Source.BorderRadius);

            ComponentStyle Accent(string color)
                => CreateComponent(Source.SurfaceColor, CardPadding,
                    new Border(1, color, Source.BorderRadius), NormalFont);

            return new()
            {
                Basic = CreateComponent(Source.SurfaceColor, CardPadding, basicBorder, NormalFont),
                Primary = Accent(Source.PrimaryColor),
                Secondary = CreateComponent(Source.BackgroundColor, CardPadding, basicBorder, NormalFont),
                Muted = CreateComponent(Source.BackgroundColor, CardPadding, basicBorder, NormalFont),
                Danger = Accent(Source.DangerColor),
                Success = Accent(Source.SuccessColor),
                Information = Accent(Source.InformationColor),
                Warning = Accent(Source.WarningColor)
            };
        }

        private static ComponentStyle CreateComponent(
            string color,
            Padding padding,
            Border border,
            FontStyle font)
        {
            return new()
            {
                Color = color,
                Padding = new Padding
                {
                    All = padding.All,
                    Left = padding.Left,
                    Right = padding.Right,
                    Top = padding.Top,
                    Bottom = padding.Bottom
                },
                Border = new(border.Width, border.Color, border.Radius),
                Font = new(font.PixelSize, font.Family, font.Color, font.Weigth)
            };
        }
    }
}
