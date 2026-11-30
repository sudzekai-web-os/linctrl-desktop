using Qt.Quick;

namespace LinCtrlDesktop.Cs.Services
{
    [QmlElement(Singleton = true)]
    public class FileService
    {
        public void Initialize() { }

        public bool Exists(string path)
            => File.Exists(path);

        public string ReadAllText(string path)
            => File.ReadAllText(path);

        public void WriteAllText(string path, string text)
            => File.WriteAllText(path, text);

        public void Delete(string path)
            => File.Delete(path);

        public string GetFileUrl(string path)
            => new Uri(Path.GetFullPath(path)).AbsoluteUri;
    }
}
