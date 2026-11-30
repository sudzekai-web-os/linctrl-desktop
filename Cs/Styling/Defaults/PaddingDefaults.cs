using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using LinCtrlDesktop.Cs.Styling.Models.Types;

namespace LinCtrlDesktop.Cs.Styling.Defaults
{
    public partial class PaddingDefaults : ViewModelBase
    {
        [ObservableProperty]
        private Padding _zero = new(0);
        [ObservableProperty]
        private Padding _button = new(12, 12, 8, 8);
        [ObservableProperty]
        private Padding _icon = new(8);
        [ObservableProperty]
        private Padding _card = new(12);
        [ObservableProperty]
        private Padding _input = new(10);
        [ObservableProperty]
        private Padding _popup = new(8);

    }
}