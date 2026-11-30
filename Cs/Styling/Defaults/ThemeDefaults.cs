using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;

namespace LinCtrlDesktop.Cs.Styling.Defaults
{
    public partial class ThemeDefaults(
        int defaultBorderWidth,
        string transparentColor,
        int defaultBorderRadius) : ViewModelBase
    {
        [ObservableProperty]
        private BorderDefaults _border = new(
            defaultBorderWidth,
            transparentColor,
            defaultBorderRadius);

        [ObservableProperty]
        private PaddingDefaults _padding = new();

    }
}