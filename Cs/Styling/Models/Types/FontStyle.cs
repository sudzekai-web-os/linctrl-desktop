using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using LinCtrlDesktop.Cs.Styling.Defaults;
using Qt.Quick;

namespace LinCtrlDesktop.Cs.Styling.Models.Types
{
    [QmlElement]
    public partial class FontStyle : ViewModelBase
    {
        [ObservableProperty]
        private int _pixelSize = 16;
        [ObservableProperty]
        private string _family = string.Empty;
        [ObservableProperty]
        private string _color = string.Empty;
        [ObservableProperty]
        private int _weigth = FontWeight.Normal;

        public FontStyle()
        {
        }

        public FontStyle(int pixelSize, string family, string color, int weigth)
        {
            _pixelSize = pixelSize;
            _family = family;
            _color = color;
            _weigth = weigth;
        }

    }
}