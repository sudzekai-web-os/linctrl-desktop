using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using Qt.Quick;
using System.ComponentModel;
using System.Collections.ObjectModel;

namespace LinCtrlDesktop.Cs.Services
{
    [QmlElement(Singleton = true)]
    public partial class ServersService : ViewModelBase
    {
        internal static ServersService Instance = null!;
        public void Initialize() { }

        [ObservableProperty]
        private Server? _currentServer;

        [ObservableProperty]
        private ObservableCollection<LayoutPage> _contentPages = [];

        public ServersService()
        {
            Instance = this;
            PagesService.Instance.PropertyChanged += PagesServicePropertyChanged;

            UpdateCurrentServer();
        }

        private void PagesServicePropertyChanged(
            object? sender,
            PropertyChangedEventArgs e)
        {
            if (e.PropertyName == nameof(PagesService.CurrentPageId))
                UpdateCurrentServer();
        }

        private void UpdateCurrentServer()
        {
            CurrentServer = AppDataService.Instance.AppData.Servers
                .FirstOrDefault(server =>
                    $"{PagesService.ServerPageIdPrefix}{server.Address}" ==
                    PagesService.Instance.CurrentPageId);

            RefreshContentPages();
        }

        public LayoutPage? GetContentPage(string pageId)
            => ContentPages.FirstOrDefault(page => page.Id == pageId);

        public Server? GetServer(string address)
            => AppDataService.Instance.AppData.Servers
                .FirstOrDefault(server => server.Address == address);

        public void RefreshContentPages()
        {
            ContentPages.Clear();
            ContentPages.Add(new(
                "plugins", "", "Плагины",
                "../Pages/Server/ServerPluginsPage.qml"));

            if (CurrentServer is null)
                return;

            foreach (var plugin in CurrentServer.Plugins)
            {
                ContentPages.Add(new(
                    $"plugin:{plugin.EntryPoint}",
                    plugin.Icon,
                    plugin.Title,
                    new Uri(ResolvePluginPath(plugin.EntryPoint)).AbsoluteUri));
            }
        }

        public bool IsPluginEnabled(Plugin plugin)
            => CurrentServer?.Plugins.Any(enabled =>
                string.Equals(
                    ResolvePluginPath(enabled.EntryPoint),
                    ResolvePluginPath(plugin.EntryPoint),
                    StringComparison.OrdinalIgnoreCase)) ?? false;

        public void AddPlugin(Plugin plugin)
        {
            if (CurrentServer is null || IsPluginEnabled(plugin))
                return;

            CurrentServer.Plugins.Add(plugin);
            RefreshContentPages();
        }

        public void RemovePlugin(Plugin plugin)
        {
            if (CurrentServer is null)
                return;

            var existing = CurrentServer.Plugins.FirstOrDefault(enabled =>
                string.Equals(
                    ResolvePluginPath(enabled.EntryPoint),
                    ResolvePluginPath(plugin.EntryPoint),
                    StringComparison.OrdinalIgnoreCase));

            if (existing is null)
                return;

            CurrentServer.Plugins.Remove(existing);
            RefreshContentPages();
        }

        public void SetSession(string jwt, string username, string role)
        {
            if (CurrentServer is null)
                return;

            CurrentServer.Jwt = jwt;
            CurrentServer.Username = username;
            CurrentServer.Role = role;
        }

        public void ClearSession()
            => SetSession(string.Empty, string.Empty, string.Empty);

        private static string ResolvePluginPath(string path)
            => Path.GetFullPath(Path.IsPathRooted(path)
                ? path
                : Path.Combine(AppContext.BaseDirectory, path));
    }
}
