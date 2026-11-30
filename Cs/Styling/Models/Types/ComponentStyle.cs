using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using Qt.Quick;

using System.ComponentModel;

namespace LinCtrlDesktop.Cs.Styling.Models.Types
{
    [QmlElement]
    public partial class ComponentStyle : ViewModelBase
    {
        [ObservableProperty]
        private string _color = string.Empty;

        [ObservableProperty]
        private Padding _padding = new();

        [ObservableProperty]
        private Border _border = new();

        [ObservableProperty]
        private FontStyle _font = new();
        public ComponentStyle()
        {
            _padding.PropertyChanged += PaddingPropertyChanged;
            _border.PropertyChanged += BorderPropertyChanged;
            _font.PropertyChanged += FontPropertyChanged;
        }

        private void PaddingPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Padding));

        partial void OnPaddingChanging(Padding? oldValue, Padding newValue)
            => oldValue!.PropertyChanged -= PaddingPropertyChanged;

        partial void OnPaddingChanged(Padding value)
            => value.PropertyChanged += PaddingPropertyChanged;

        private void BorderPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Border));

        partial void OnBorderChanging(Border? oldValue, Border newValue)
            => oldValue!.PropertyChanged -= BorderPropertyChanged;

        partial void OnBorderChanged(Border value)
            => value.PropertyChanged += BorderPropertyChanged;

        private void FontPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Font));

        partial void OnFontChanging(FontStyle? oldValue, FontStyle newValue)
            => oldValue!.PropertyChanged -= FontPropertyChanged;

        partial void OnFontChanged(FontStyle value)
            => value.PropertyChanged += FontPropertyChanged;

    }
}
