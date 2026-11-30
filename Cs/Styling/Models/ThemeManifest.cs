using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using LinCtrlDesktop.Cs.Styling.Utilities;

namespace LinCtrlDesktop.Cs.Styling.Models
{
    public partial class ThemeManifest : ViewModelBase
    {
        [ObservableProperty]
        private string _name = "Тёмная";
        [ObservableProperty]
        private string _description = "Встроенная тёмная тема приложения";

        [ObservableProperty]
        private string _iconsFontFamily = "bootstrap-icons";

        [ObservableProperty]
        private string _primaryColor = "#fe2201";
        [ObservableProperty]
        private string _dangerColor = "#dc3545";
        [ObservableProperty]
        private string _successColor = "#28a745";
        [ObservableProperty]
        private string _informationColor = "#17a2b8";
        [ObservableProperty]
        private string _warningColor = "#e0a52b";

        [ObservableProperty]
        private string _backgroundColor = "#181818";
        [ObservableProperty]
        private string _surfaceColor = "#1c1c1c";
        [ObservableProperty]
        private string _hoverColor = "#2e2e2e";
        [ObservableProperty]
        private string _activeColor = "#383838";
        [ObservableProperty]
        private string _borderColor = "#3d3d3d";

        [ObservableProperty]
        private string _foregroundColor = "#ffffff";
        [ObservableProperty]
        private string _alternativeForegroundColor = "#000000";
        [ObservableProperty]
        private string _mutedColor = "#808080";
        [ObservableProperty]
        private string _disabledColor = "#555555";
        [ObservableProperty]
        private string _transparentColor = "transparent";
        [ObservableProperty]
        private string _selectionColor = string.Empty;
        [ObservableProperty]
        private string _selectedTextColor = string.Empty;
        [ObservableProperty]
        private string _placeholderColor = string.Empty;

        [ObservableProperty]
        private string _fontFamily = "Segoe UI";

        [ObservableProperty]
        private int _fontSize = 16;
        [ObservableProperty]
        private int _iconSize = 22;
        [ObservableProperty]
        private int _headingSize = 26;
        [ObservableProperty]
        private int _subheadingSize = 20;
        [ObservableProperty]
        private int _captionSize = 12;

        [ObservableProperty]
        private int _borderRadius = 10;

        [ObservableProperty]
        private double _hoverEffect = 1.2;
        [ObservableProperty]
        private double _activeEffect = -1.2;
        [ObservableProperty]
        private double _disabledEffect = 0.1;

        public void NormalizeOptionalColors()
        {
            if (string.IsNullOrEmpty(SelectionColor))
                SelectionColor = PrimaryColor;

            if (string.IsNullOrEmpty(SelectedTextColor))
                SelectedTextColor = ColorConverter.Contrast(SelectionColor);

            if (string.IsNullOrEmpty(PlaceholderColor))
                PlaceholderColor = MutedColor;
        }

    }
}