using Qt.Quick;
using CommunityToolkit.Mvvm.ComponentModel;

namespace LinCtrlDesktop.Cs.Models
{
    [QmlElement]
    public partial class LayoutPage : ViewModelBase
    {
        [ObservableProperty]
        private string _id = string.Empty;
        [ObservableProperty]
        private string _icon = string.Empty;
        [ObservableProperty]
        private string _title = string.Empty;
        [ObservableProperty]
        private string _source = string.Empty;
        [ObservableProperty]
        private object? _properties;

        public LayoutPage() { }

        public LayoutPage(
            string id,
            string icon,
            string title,
            string source,
            object? properties = null)
        {
            _id = id;
            _icon = icon;
            _title = title;
            _source = source;
            _properties = properties;
        }

    }
}
