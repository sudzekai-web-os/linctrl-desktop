using CommunityToolkit.Mvvm.ComponentModel;
using Qt.Quick;

namespace LinCtrlDesktop.Cs.Models
{
    [QmlElement]
    public partial class Plugin : ViewModelBase
    {
        [ObservableProperty]
        private string _icon = string.Empty;
        [ObservableProperty]
        private string _title = string.Empty;
        [ObservableProperty]
        private string _description = string.Empty;
        [ObservableProperty]
        private string _entryPoint = string.Empty;

    }
}