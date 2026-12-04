import QtQuick
import QtQuick.Controls.Basic
import "qml/layouts"
import "qml/styles"
import "qml/services"

ApplicationWindow {
    id: window
    minimumWidth: 750
    minimumHeight: 480
    title: qsTr("LinCtrl")
    visible: true
    background: Rectangle {
        color: Styles.currentTheme.card.secondary.color
    }

    MainLayout {
        anchors.fill: parent
    }

    Component.onCompleted: () => {
        PluginService.loadPlugins()
    }
}
