using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using LinCtrlDesktop.Cs.Styling.Models.Types;

namespace LinCtrlDesktop.Cs.Styling.Defaults
{
    public partial class BorderDefaults(
        int defaultBorderWidth,
        string transparentColor,
        int defaultBorderRadius) : ViewModelBase
    {
        [ObservableProperty]
        private Border _zero = new(0, transparentColor, 0);

        public Border Basic(string borderColor, int width = -1)
            => CreateBorder(borderColor, width);

        public Border Hover(string borderColor, int width = -1)
            => CreateBorder(borderColor, width);

        public Border Active(string borderColor, int width = -1)
            => CreateBorder(borderColor, width);

        private Border CreateBorder(string color, int width)
            => new(
                width >= 0 ? width : defaultBorderWidth,
                color,
                defaultBorderRadius);
    }
}