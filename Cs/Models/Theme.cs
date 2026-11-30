using Qt.Quick;
using CommunityToolkit.Mvvm.ComponentModel;

namespace LinCtrlDesktop.Cs.Models
{
    [QmlElement]
    public partial class Theme : ViewModelBase
    {
        [ObservableProperty]
        private string _source = string.Empty;

    }
}
