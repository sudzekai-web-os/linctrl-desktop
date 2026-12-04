pragma Singleton

import QtQuick
import linctrl_desktop as Backend

QtObject {
    property var plugins: []

    function loadPlugins() {
        let pluginDirs = DirectoryService.getDirectories("plugins").map(dir => `plugins/${dir}`);

        plugins = [];

        for (let pluginDir of pluginDirs) {
            let manifest = JSON.parse(FileService.readAllText(pluginDir + "/manifest.json"));

            plugins = [...plugins,
                {
                    icon: manifest.icon,
                    title: manifest.title,
                    description: manifest.description,
                    entryPoint: pluginDir + "/" + manifest.entryPoint
                }
            ];
        }
    }

    function getCurrentServer() {
        return Backend.ApplicationService.currentServer;
    }

    function enableServerPlugin(plugin) {
        const server = getCurrentServer();

        if (!server)
            return;

        const plugins = server.plugins;

        for (let i = 0; i < plugins.count; ++i) {
            if (plugins.get(i).entryPoint === plugin.entryPoint)
                return;
        }

        plugins.append({
            icon: plugin.icon,
            title: plugin.title,
            description: plugin.description,
            entryPoint: plugin.entryPoint
        });
    }

    function disableServerPlugin(plugin) {
        const server = getCurrentServer();

        if (!server)
            return;

        const plugins = server.plugins;

        for (let i = plugins.count - 1; i >= 0; --i) {
            if (plugins.get(i).entryPoint === plugin.entryPoint)
                plugins.remove(i);
        }
    }

    function getServerPlugins() {
        return getCurrentServer()?.plugins ?? null;
    }
}
