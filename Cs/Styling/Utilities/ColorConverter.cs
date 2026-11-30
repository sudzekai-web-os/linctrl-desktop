using System.Globalization;

namespace LinCtrlDesktop.Cs.Styling.Utilities
{
    public static class ColorConverter
    {
        public static string Lighter(string color, double factor)
        {
            var (a, r, g, b) = Parse(color);

            return ToHex(a,
                Clamp(r * factor),
                Clamp(g * factor),
                Clamp(b * factor));
        }

        public static string Darker(string color, double factor)
        {
            if (factor <= 0)
                throw new ArgumentOutOfRangeException(nameof(factor));

            var (a, r, g, b) = Parse(color);

            return ToHex(a,
                Clamp(r / factor),
                Clamp(g / factor),
                Clamp(b / factor));
        }

        public static string Alpha(string color, double alpha)
        {
            var (sourceAlpha, r, g, b) = Parse(color);

            return ToHex(
                Clamp(sourceAlpha * Math.Clamp(alpha, 0.0, 1.0)),
                r, g, b);
        }

        public static string Contrast(string color)
        {
            var (sourceAlpha, r, g, b) = Parse(color);

            static double Linear(byte value)
            {
                var channel = value / 255.0;
                return channel <= 0.04045
                    ? channel / 12.92
                    : Math.Pow((channel + 0.055) / 1.055, 2.4);
            }

            var luminance =
                0.2126 * Linear(r) +
                0.7152 * Linear(g) +
                0.0722 * Linear(b);

            return luminance > 0.179 ? "#000000" : "#ffffff";
        }

        public static string Tint(string background, string foreground, double opacity)
        {
            var (backgroundAlpha, br, bg, bb) = Parse(background);
            var (foregroundAlpha, fr, fg, fb) = Parse(foreground);
            var alpha = foregroundAlpha / 255.0 * Math.Clamp(opacity, 0.0, 1.0);
            var remaining = backgroundAlpha / 255.0 * (1 - alpha);
            var resultAlpha = alpha + remaining;

            if (resultAlpha == 0)
                return "#00000000";

            return ToHex(
                Clamp(resultAlpha * 255),
                Clamp((fr * alpha + br * remaining) / resultAlpha),
                Clamp((fg * alpha + bg * remaining) / resultAlpha),
                Clamp((fb * alpha + bb * remaining) / resultAlpha));
        }

        private static (byte A, byte R, byte G, byte B) Parse(string color)
        {
            if (string.Equals(color, "transparent", StringComparison.OrdinalIgnoreCase))
                return (0, 0, 0, 0);

            color = color.TrimStart('#');

            if (color.Length == 6)
                color = "FF" + color;

            if (color.Length != 8)
                throw new FormatException("Invalid color format.");

            return (
                ParseByte(color[0..2]),
                ParseByte(color[2..4]),
                ParseByte(color[4..6]),
                ParseByte(color[6..8])
            );
        }

        private static byte ParseByte(string value)
            => byte.Parse(value, NumberStyles.HexNumber);

        private static byte Clamp(double value)
            => (byte)Math.Clamp(Math.Round(value), 0, 255);

        private static string ToHex(byte a, byte r, byte g, byte b)
            => $"#{a:X2}{r:X2}{g:X2}{b:X2}";
    }
}