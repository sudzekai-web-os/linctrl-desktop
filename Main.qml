import QtQuick
import QtQuick.Controls.Basic

import Application
import Qml.Layouts

ApplicationWindow {
    id: window
    minimumWidth: 750
    minimumHeight: 480
    title: qsTr("LinCtrl")
    visible: true
    background: Rectangle {
        color: AppStyles.currentTheme.card.secondary.color
    }

    Component.onCompleted: () => {
        AppDataService.initialize();
        AppStyles.initialize();
        DirectoryService.initialize();
        FileService.initialize();
        PagesService.initialize();
        PluginService.initialize();
        PluginService.loadPlugins();
        ServersService.initialize();
    }

    Instantiator {
        model: FontService.fonts

        delegate: FontLoader {
            required property string modelData

            source: modelData

            onStatusChanged: {
                if (status === FontLoader.Ready)
                    console.log("Font loaded:", name)

                if (status === FontLoader.Error)
                    console.error("Font loading failed:", source)
            }
        }
    }

    MainLayout {
        anchors.fill: parent
    }
}
