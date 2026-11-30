using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using Qt.Quick;

namespace LinCtrlDesktop.Cs.Styling.Models.Types
{
    [QmlElement]
    public partial class Border : ViewModelBase
    {
        [ObservableProperty]
        private int _width;
        [ObservableProperty]
        private string _color = string.Empty;
        [ObservableProperty]
        private int _radius;

        public Border()
        {
        }

        public Border(int width)
        {
            _width = width;
        }

        public Border(int width, string color, int radius)
        {
            _width = width;
            _color = color;
            _radius = radius;
        }

    }
}