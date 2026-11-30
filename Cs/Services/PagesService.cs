using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using Qt.Quick;
using System.Collections.ObjectModel;
using System.ComponentModel;

namespace LinCtrlDesktop.Cs.Services
{
    [QmlElement(Singleton = true)]
    public partial class PagesService : ViewModelBase
    {
        public void Initialize() { }

        public const string ServerPageIdPrefix = "server:";
        private const string _serverLayoutSource = "../Layouts/ServerLayout.qml";

        [ObservableProperty]
        private string _currentPageId = string.Empty;

        private readonly HashSet<LayoutPage> _subscribedServerPages = [];
        [ObservableProperty]
        private int _serverPagesRevision;

        public PagesService()
        {
            var appDataService = AppDataService.Instance ?? new AppDataService();

            ServerPages.CollectionChanged += (sender, e) =>
            {
                foreach (var server in _subscribedServerPages.ToArray())
                {
                    if (!ServerPages.Contains(server))
                    {
                        server.PropertyChanged -= ServerPagesPropertyChanged;
                        _subscribedServerPages.Remove(server);
                    }
                }

                foreach (var serverPage in ServerPages)
                {
                    if (_subscribedServerPages.Add(serverPage))
                        serverPage.PropertyChanged += ServerPagesPropertyChanged;
                }

                OnPropertyChanged(nameof(ServerPages));
                ServerPagesRevision++;
            };

            appDataService.AppData.PropertyChanged += AppDataPropertyChanged;

            Instance = this;

            foreach (var server in appDataService.AppData.Servers)
                AddServerPage(server);
        }

        internal static PagesService Instance = null!;

        [ObservableProperty]
        private List<LayoutPage> _systemPages = [
            new("home", "", "Главная", "../Pages/Home/HomePage.qml"),
            new("plugins", "\uF77D", "Плагины", "../Pages/Plugins/PluginsPage.qml"),
            new("options", "\uF3E5", "Настройки", "../Pages/Options/OptionsPage.qml"),
        ];
        public LayoutPage? GetPage(string pageId)
        {
            return SystemPages.FirstOrDefault(page => page.Id == pageId)
                ?? ServerPages.FirstOrDefault(page => page.Id == pageId);
        }

        [ObservableProperty]
        private ObservableCollection<LayoutPage> _serverPages = [];

        public List<LayoutPage> GetServerPages()
            => ServerPages.ToList();

        public void AddServerPage(Server server)
        {
            if (ServerPages.Any(page => page.Id == $"{ServerPageIdPrefix}{server.Address}"))
                return;

            ServerPages.Add(new(
                $"{ServerPageIdPrefix}{server.Address}",
                server.Icon,
                server.Name,
                _serverLayoutSource));
        }

        public void RemoveServerPage(Server server)
        {
            var existing = ServerPages.FirstOrDefault(p => p.Id == $"{ServerPageIdPrefix}{server.Address}");

            if (existing == null)
                return;

            ServerPages.Remove(existing);
        }

        private void SynchronizeServerPages()
        {
            var servers = AppDataService.Instance.AppData.Servers;

            foreach (var page in ServerPages.ToArray())
            {
                if (!servers.Any(s =>
                    $"{ServerPageIdPrefix}{s.Address}" == page.Id))
                {
                    ServerPages.Remove(page);
                }
            }

            foreach (var server in servers)
            {
                var id = $"{ServerPageIdPrefix}{server.Address}";

                var page = ServerPages.FirstOrDefault(p => p.Id == id);

                if (page == null)
                {
                    AddServerPage(server);
                    continue;
                }

                page.Icon = server.Icon;
                page.Title = server.Name;
            }

            if (CurrentPageId.StartsWith(ServerPageIdPrefix) &&
                !ServerPages.Any(p => p.Id == CurrentPageId))
            {
                CurrentPageId = "home";
            }
        }

        private void ServerPagesPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(ServerPages));

        private void AppDataPropertyChanged(
            object? sender,
            PropertyChangedEventArgs e)
        {
            if (e.PropertyName == nameof(AppData.Servers))
                SynchronizeServerPages();
        }
    }
}
