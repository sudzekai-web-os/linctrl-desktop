using CommunityToolkit.Mvvm.ComponentModel;
using Qt.Quick;
using System.Collections.ObjectModel;
using System.ComponentModel;

namespace LinCtrlDesktop.Cs.Models
{
    [QmlElement]
    public partial class Server : ViewModelBase
    {
        [ObservableProperty]
        private string _icon = string.Empty;
        [ObservableProperty]
        private string _name = string.Empty;
        [ObservableProperty]
        private string _address = string.Empty;
        [ObservableProperty]
        private string _username = string.Empty;
        [ObservableProperty]
        private string _role = string.Empty;
        [ObservableProperty]
        private string _jwt = string.Empty;
        private readonly HashSet<Plugin> _subscribedPlugins = [];

        public Server()
        {
            Plugins.CollectionChanged += (sender, e) =>
            {
                foreach (var plugin in _subscribedPlugins.ToArray())
                {
                    if (!Plugins.Contains(plugin))
                    {
                        plugin.PropertyChanged -= PluginPropertyChanged;
                        _subscribedPlugins.Remove(plugin);
                    }
                }

                foreach (var plugin in Plugins)
                {
                    if (_subscribedPlugins.Add(plugin))
                        plugin.PropertyChanged += PluginPropertyChanged;
                }

                OnPropertyChanged(nameof(Plugins));
            };
        }

        private void PluginPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Plugins));

        [ObservableProperty]
        private ObservableCollection<Plugin> _plugins = [];
    }
}