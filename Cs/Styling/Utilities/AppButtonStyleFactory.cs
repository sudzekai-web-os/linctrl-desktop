using LinCtrlDesktop.Cs.Styling.Models.Types;

namespace LinCtrlDesktop.Cs.Styling.Utilities
{
    public class AppButtonStyleFactory
    {
        private bool _filled;
        private bool _outline;

        private string _normalColor = "#00000000";
        private string _disabledFontColor = "#555555";

        private double _hoverEffect = 1.2;
        private double _activeEffect = -1.2;
        private double _disabledEffect = 0.5;

        private Padding _padding = new(10);
        private Border _border = new();

        private FontStyle _normalFont = new();
        private FontStyle _hoverFont = new();
        private FontStyle _activeFont = new();

        public AppButtonStyleFactory Fill(
            string color,
            bool filled = true)
        {
            _normalColor = color;
            _filled = filled || _outline;

            return this;
        }

        public AppButtonStyleFactory Insets(Padding padding)
        {
            _padding = padding;
            return this;
        }

        public AppButtonStyleFactory Outline(
            Border border,
            bool outline = false)
        {
            _border = border;
            _outline = outline;

            if (_outline)
                _filled = true;

            return this;
        }

        public AppButtonStyleFactory Fonts(
            FontStyle normalFont,
            FontStyle hoverFont,
            FontStyle activeFont)
        {
            _normalFont = normalFont;
            _hoverFont = hoverFont;
            _activeFont = activeFont;

            return this;
        }

        public AppButtonStyleFactory DisabledFontColor(string color)
        {
            _disabledFontColor = color;
            return this;
        }

        public AppButtonStyleFactory Effects(
            double hoverEffect,
            double activeEffect,
            double disabledEffect)
        {
            _hoverEffect = hoverEffect;
            _activeEffect = activeEffect;
            _disabledEffect = disabledEffect;

            return this;
        }

        public ComponentStyleStates Build()
        {
            return new ComponentStyleStates
            {
                Basic = CreateState(
                    _normalColor,
                    _normalFont),

                Hover = CreateState(
                    ApplyEffect(_normalColor, _hoverEffect),
                    _hoverFont),

                Active = CreateState(
                    ApplyEffect(_normalColor, _activeEffect),
                    _activeFont),

                Disabled = CreateState(
                    ApplyEffect(_normalColor, _disabledEffect),
                    new FontStyle(
                        _normalFont.PixelSize,
                        _normalFont.Family,
                        _disabledFontColor,
                        _normalFont.Weigth))
            };
        }

        private static string ApplyEffect(string color, double effect)
        {
            return effect switch
            {
                > 1 => ColorConverter.Lighter(color, effect),

                < -1 => ColorConverter.Darker(color, Math.Abs(effect)),

                _ => ColorConverter.Alpha(color, Math.Abs(effect))
            };
        }

        private ComponentStyle CreateState(string color, FontStyle font)
        {
            var fontCopy = new FontStyle(
                font.PixelSize,
                font.Family,
                _outline ? color : font.Color,
                font.Weigth);

            return new ComponentStyle
            {
                Color = _filled && !_outline
                    ? color
                    : "#00000000",

                Padding = new Padding
                {
                    All = _padding.All,
                    Left = _padding.Left,
                    Right = _padding.Right,
                    Top = _padding.Top,
                    Bottom = _padding.Bottom
                },

                Border = new Border(
                    _outline
                        ? Math.Max(1, _border.Width)
                        : _border.Width,

                    _outline
                        ? color
                        : _border.Color,

                    _border.Radius),

                Font = fontCopy
            };
        }
    }
}