using LinCtrlDesktop.Cs.Models;
using LinCtrlDesktop.Cs.Styling.Models;
using Qt.Quick;
using CommunityToolkit.Mvvm.ComponentModel;
using System.ComponentModel;

namespace LinCtrlDesktop.Cs.Styling
{
    [QmlElement(Singleton = true)]
    public partial class AppStyles : ViewModelBase
    {
        public void Initialize() { }

        [ObservableProperty]
        private ThemeDescriptor _currentTheme = null!;
        public AppStyles()
        {
            CurrentTheme = new();
        }

        public void ReloadTheme()
        {
            CurrentTheme.Detach();

            CurrentTheme = new();
        }

        private void CurrentThemePropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(CurrentTheme));

        partial void OnCurrentThemeChanging(ThemeDescriptor value)
        {
            if (_currentTheme is not null)
                _currentTheme.PropertyChanged -= CurrentThemePropertyChanged;
        }

        partial void OnCurrentThemeChanged(ThemeDescriptor value)
            => value.PropertyChanged += CurrentThemePropertyChanged;
    }
}
