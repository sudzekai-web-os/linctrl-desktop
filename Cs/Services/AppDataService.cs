using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using LinCtrlDesktop.Cs.Utilities;
using Qt.Quick;
using System.ComponentModel;
using System.Text.Json;

namespace LinCtrlDesktop.Cs.Services
{
    [QmlElement(Singleton = true)]
    public partial class AppDataService : ViewModelBase
    {
        private readonly string _appDataPath =
            Path.Combine(AppContext.BaseDirectory, "appdata.json");

        [ObservableProperty]
        private AppData _appData = null!;

        internal static AppDataService Instance = null!;

        public AppDataService()
        {
            Instance = this;
            AppData = LoadAppData();
        }

        public void Initialize()
        {
            _ = AppData;
        }

        public void AddServer(string name, string address, string icon)
        {
            name = name.Trim();
            address = address.Trim();

            if (name.Length == 0 || address.Length == 0)
                return;

            if (AppData.Servers.Any(server => server.Address == address))
                return;

            var server = new Server
            {
                Name = name,
                Address = address,
                Icon = icon
            };

            AppData.Servers.Add(server);
            PagesService.Instance?.AddServerPage(server);
        }

        public void RemoveServer(Server server)
        {
            if (!AppData.Servers.Remove(server))
                return;

            PagesService.Instance?.RemoveServerPage(server);
        }

        public void RemoveServerByAddress(string address)
        {
            var server = AppData.Servers.FirstOrDefault(item => item.Address == address);

            if (server is not null)
                RemoveServer(server);
        }

        public List<Server> GetServers()
            => AppData.Servers.ToList();

        private AppData LoadAppData()
        {
            AppData? appData = null;

            if (File.Exists(_appDataPath))
            {
                try
                {
                    appData = Json.Deserialize<AppData>(
                        File.ReadAllText(_appDataPath));
                }
                catch (JsonException)
                {
                }
            }

            if (appData is null)
            {
                appData = new AppData();
                SaveAppData(appData);
            }

            appData.PropertyChanged += AppDataPropertyChanged;

            return appData;
        }

        private void AppDataPropertyChanged(
            object? sender,
            PropertyChangedEventArgs e)
        {
            if (sender is AppData appData)
            {
                SaveAppData(appData);

                OnPropertyChanged(nameof(AppData));
            }
        }

        private void SaveAppData(AppData appData)
        {
            File.WriteAllText(
                _appDataPath,
                Json.Serialize(appData));
        }
    }
}
