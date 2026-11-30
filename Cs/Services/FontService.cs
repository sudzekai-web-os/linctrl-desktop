using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using Qt.Quick;

namespace LinCtrlDesktop.Cs.Services
{
    [QmlElement(Singleton = true)]
    public partial class FontService : ViewModelBase
    {
        [ObservableProperty]
        private string[] _fonts = [];

        public FontService()
        {
            ReloadFonts();
        }

        public void ReloadFonts()
        {
            Fonts = LoadFonts();
        }

        private static string[] LoadFonts()
        {
            var path = Path.Combine(AppContext.BaseDirectory, "fonts");

            Directory.CreateDirectory(path);

            return Directory.EnumerateFiles(
                    path, "*", SearchOption.AllDirectories)
                .Where(file => Path.GetExtension(file).ToLowerInvariant()
                    is ".ttf" or ".otf" or ".ttc")
                .Select(file => new Uri(file).AbsoluteUri)
                .ToArray();
        }
    }
}