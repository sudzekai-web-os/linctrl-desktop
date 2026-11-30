import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
RowLayout {
    id: root
    property var tabs: []
    property int currentIndex: 0
    default property alias pageContent: content.data
    spacing: 16
    ColumnLayout {
        Layout.preferredWidth: 168
        Layout.maximumWidth: 168
        Layout.fillHeight: true
        Repeater {
            model: root.tabs
            DefaultButton {
                required property int index
                required property string modelData
                Layout.fillWidth: true
                text: modelData; navigation: true; selected: root.currentIndex === index
                onClicked: root.currentIndex = index
            }
        }
        Item { Layout.fillHeight: true }
    }
    Rectangle { Layout.fillHeight: true; implicitWidth: 1; color: Theme.palette.line }
    ColumnLayout { id: content; Layout.fillWidth: true; Layout.fillHeight: true }
}
