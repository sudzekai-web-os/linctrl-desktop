import QtQuick
import QtQuick.Controls.Basic
import "styles"
import "services"

ApplicationWindow {
    id: window
    minimumWidth: 750
    minimumHeight: 480
    title: qsTr("LinCtrl")
    visible: true
    background: Rectangle {
        color: Styles.currentTheme.card.secondary.color
    }

    Loader {
        anchors.fill: parent
        source: "roots/MainRoot.qml"
    }

    Component.onCompleted: () => {
        PluginService.loadPlugins()
    }
}
