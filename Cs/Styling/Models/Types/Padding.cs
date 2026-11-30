using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using Qt.Quick;

namespace LinCtrlDesktop.Cs.Styling.Models.Types
{
    [QmlElement]
    public partial class Padding : ViewModelBase
    {
        [ObservableProperty]
        private int _all = -1;
        [ObservableProperty]
        private int _left;
        [ObservableProperty]
        private int _right;
        [ObservableProperty]
        private int _top;
        [ObservableProperty]
        private int _bottom;

        public Padding()
        {
        }

        public Padding(int all)
        {
            _all = all;
        }

        public Padding(int left, int right, int top, int bottom)
        {
            _left = left;
            _right = right;
            _top = top;
            _bottom = bottom;
        }

    }
}