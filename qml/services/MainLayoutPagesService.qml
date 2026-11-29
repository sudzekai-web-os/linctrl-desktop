pragma Singleton

import QtQuick

QtObject {
    id: root

    // property string currentPageId: "server:192.168.0.3:5199"
    property string currentPageId: "home"
    // property string currentPageId: "options"
    // property string currentPageId: "plugins"

    readonly property var systemPages: [
        {
            id: "home",
            icon: "",
            title: "Главная",
            source: "../pages/HomePage.qml"
        },
        {
            id: "plugins",
            icon: "\uF77D",
            title: "Плагины",
            source: "../pages/PluginsPage.qml"
        },
        {
            id: "options",
            icon: "\uF3E5",
            title: "Настройки",
            source: "../pages/OptionsPage.qml"
        }
    ]

    property var pages: []

    Component.onCompleted: updatePages()

    function updatePages() {
        try {
            let appdata = JSON.parse(FileService.readAllText("appdata.json"));

            root.pages = (appdata?.servers ?? []).map(srv => ({
                id: "server:" + srv.address,
                icon: srv.icon ?? "\uF52C",
                title: srv.name,
                source: "../layouts/ServerLayout.qml",
                properties: {
                    name: srv.name,
                    address: srv.address,
                    jwt: srv.jwt,
                    username: srv.username,
                    role: srv.role,
                    loginPhase: srv.jwt?.length === 0
                }
            }));
        } catch (error) {
            console.warn("Failed to load pages:", error);
            root.pages = [];
        }
    }
}