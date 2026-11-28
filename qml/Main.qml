import QtQuick
import QtQuick.Controls.Basic
import "styles"

ApplicationWindow {
    id: window
    minimumWidth: 640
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
}
