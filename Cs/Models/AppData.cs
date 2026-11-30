using CommunityToolkit.Mvvm.ComponentModel;
using Qt.Quick;
using System.Collections.ObjectModel;
using System.ComponentModel;

namespace LinCtrlDesktop.Cs.Models
{
    [QmlElement]
    public partial class AppData : ViewModelBase
    {
        [ObservableProperty]
        private Theme _theme = new() { Source = "themes/dark.json" };

        private readonly HashSet<Server> _subscribedServers = [];
        [ObservableProperty]
        private int _serversRevision;

        public AppData()
        {
            Theme.PropertyChanged += ThemePropertyChanged;

            Servers.CollectionChanged += (sender, e) =>
            {
                foreach (var server in _subscribedServers.ToArray())
                {
                    if (!Servers.Contains(server))
                    {
                        server.PropertyChanged -= ServersPropertyChanged;
                        _subscribedServers.Remove(server);
                    }
                }

                foreach (var plugin in Servers)
                {
                    if (_subscribedServers.Add(plugin))
                        plugin.PropertyChanged += ServersPropertyChanged;
                }

                OnPropertyChanged(nameof(Servers));
                ServersRevision++;
            };
        }

        private void ServersPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Servers));

        private void ThemePropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Theme));

        partial void OnThemeChanging(Theme? oldValue, Theme newValue)
            => oldValue!.PropertyChanged -= ThemePropertyChanged;

        partial void OnThemeChanged(Theme value)
            => value.PropertyChanged += ThemePropertyChanged;

        [ObservableProperty]
        private ObservableCollection<Server> _servers = [];
    }
}
