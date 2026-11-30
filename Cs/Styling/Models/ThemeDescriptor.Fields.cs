using LinCtrlDesktop.Cs.Styling.Defaults;
using LinCtrlDesktop.Cs.Styling.Models.Elements;
using LinCtrlDesktop.Cs.Styling.Models.Types;
using LinCtrlDesktop.Cs.Styling.Utilities;

namespace LinCtrlDesktop.Cs.Styling.Models
{
    public partial class ThemeDescriptor
    {
        private T CreateFieldStyles<T>(bool comboBox)
            where T : SemanticStyle<ComponentStyleStates>, new()
        {
            var basic = CreateField(
                Source.BackgroundColor, Source.PrimaryColor,
                false, !comboBox,
                new Border(1, Source.BorderColor, Source.BorderRadius));

            ComponentStyleStates Accent(string color)
                => CreateField(
                    Source.BackgroundColor, color, true, !comboBox,
                    new Border(1, color, Source.BorderRadius));

            return new T
            {
                Basic = basic,
                Primary = comboBox ? basic : Accent(Source.PrimaryColor),
                Secondary = comboBox
                    ? basic
                    : CreateField(
                        Source.SurfaceColor, Source.PrimaryColor,
                        false, true,
                        new Border(0, Source.TransparentColor, Source.BorderRadius)),
                Muted = basic,
                Danger = Accent(Source.DangerColor),
                Success = Accent(Source.SuccessColor),
                Information = comboBox ? basic : Accent(Source.InformationColor),
                Warning = basic
            };
        }

        private ComponentStyleStates CreateField(
            string fill,
            string accent,
            bool tinted,
            bool hoverFill,
            Border border)
        {
            var hoverColor = tinted
                ? ColorConverter.Tint(fill, accent, 0.05)
                : hoverFill ? Source.HoverColor : fill;

            var activeColor = tinted
                ? ColorConverter.Tint(fill, accent, 0.1)
                : fill;

            var hoverBorder = new Border(
                border.Width,
                tinted ? accent : Source.MutedColor,
                border.Radius);

            var activeBorder = new Border(
                1, accent, Source.BorderRadius);

            var disabledBorder = new Border(
                1, Source.BorderColor, Source.BorderRadius);

            return new()
            {
                Basic = CreateComponent(fill, InputPadding, border, NormalFont),
                Hover = CreateComponent(hoverColor, InputPadding, hoverBorder, NormalFont),
                Active = CreateComponent(activeColor, InputPadding, activeBorder, NormalFont),
                Disabled = CreateComponent(
                    Source.SurfaceColor, InputPadding, disabledBorder, DisabledFont)
            };
        }

        private AppPopupStyle CreatePopupStyles()
        {
            var border = new Border(
                1, Source.BorderColor, Source.BorderRadius);

            var style = CreateComponent(
                Source.SurfaceColor, PopupPadding, border, NormalFont);

            var states = new ComponentStyleStates
            {
                Basic = style,
                Hover = style,
                Active = style,
                Disabled = style
            };

            return new()
            {
                Basic = states,
                Primary = states,
                Secondary = states,
                Muted = states,
                Danger = states,
                Success = states,
                Information = states,
                Warning = states
            };
        }

    }
}
