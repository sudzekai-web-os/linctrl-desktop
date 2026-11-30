using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using LinCtrlDesktop.Cs.Utilities;
using Qt.Quick;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Diagnostics;
using System.Text.Json;

namespace LinCtrlDesktop.Cs.Services
{

    [QmlElement(Singleton = true)]
    public partial class PluginService : ViewModelBase
    {
        public void Initialize() { }

        private readonly HashSet<Plugin> _subscribedPlugins = [];

        private readonly string _pluginsDirectory =
            Path.Combine(AppContext.BaseDirectory, "plugins");

        private const string _pluginManifestFileName = "manifest.json";

        [ObservableProperty]
        private ObservableCollection<Plugin> _plugins = [];

        public PluginService()
        {
            Plugins.CollectionChanged += (sender, e) =>
            {
                foreach (var plugin in _subscribedPlugins.ToArray())
                {
                    if (!Plugins.Contains(plugin))
                    {
                        plugin.PropertyChanged -= PluginsPropertyChanged;
                        _subscribedPlugins.Remove(plugin);
                    }
                }

                foreach (var plugin in Plugins)
                {
                    if (_subscribedPlugins.Add(plugin))
                        plugin.PropertyChanged += PluginsPropertyChanged;
                }

                OnPropertyChanged(nameof(Plugins));
            };
        }

        private void PluginsPropertyChanged(
            object? sender,
            PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Plugins));

        public void LoadPlugins()
        {
            Plugins.Clear();

            Directory.CreateDirectory(_pluginsDirectory);

            foreach (var pluginDir in Directory.EnumerateDirectories(_pluginsDirectory))
            {
                var manifestPath = Path.Combine(
                    pluginDir,
                    _pluginManifestFileName);

                if (!File.Exists(manifestPath))
                    continue;

                try
                {
                    var plugin = Json.Deserialize<Plugin>(
                        File.ReadAllText(manifestPath));

                    if (plugin is not null)
                    {
                        plugin.EntryPoint = Path.GetFullPath(
                            Path.Combine(pluginDir, plugin.EntryPoint));
                        Plugins.Add(plugin);
                    }
                }
                catch (Exception ex) when (
                    ex is JsonException or IOException or UnauthorizedAccessException)
                {
                    Debug.WriteLine(
                        $"Failed to load plugin '{pluginDir}': {ex.Message}");
                }
            }
        }
    }
}