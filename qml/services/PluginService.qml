pragma Singleton

import QtQuick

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

    function getCurrentServer(appdata) {
        let page = MainLayoutPagesService.pages.find(x => x.id === MainLayoutPagesService.currentPageId);

        return appdata.servers.find(x => x.address === page?.properties?.address);
    }

    function enableServerPlugin(plugin) {
        let appdata = AppDataService.load();
        let server = getCurrentServer(appdata);

        if (!server)
            return;

        server.plugins = server.plugins ?? [];
        if (server.plugins.some(x => x.entryPoint === plugin.entryPoint))
            return;

        server.plugins = [...server.plugins, plugin];

        AppDataService.update(appdata);
    }

    function disableServerPlugin(plugin) {
        let appdata = AppDataService.load();
        let server = getCurrentServer(appdata);

        if (!server)
            return;

        server.plugins = (server.plugins ?? []).filter(x => x.entryPoint !== plugin.entryPoint);

        AppDataService.update(appdata);
    }

    function getServerPlugins() {
        let appdata = AppDataService.load();
        let server = getCurrentServer(appdata);

        return server?.plugins ?? [];
    }
}
