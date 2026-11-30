import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
Rectangle {
    id: root
    required property string page
    signal openPage(string page)
    color: Theme.palette.surface
    component NavIcon: DefaultButton {
        property string label
        Layout.preferredWidth: 40; Layout.preferredHeight: 40
        Layout.minimumWidth: 40; Layout.maximumWidth: 40
        horizontalPadding: 0
        background: Rectangle {
            radius: 8
            color: parent.selected ? Qt.tint(Theme.palette.surface, Qt.alpha(Theme.palette.accent, 0.10))
                : parent.hovered || parent.down ? Theme.palette.background : "transparent"
            border.width: parent.activeFocus ? 2 : 0
            border.color: Theme.palette.accent
        }
        font.family: "bootstrap-icons"; font.pixelSize: 20
        Accessible.name: label
        ToolTip.visible: hovered
        ToolTip.text: label
        ToolTip.delay: 300
    }
    ColumnLayout {
        anchors.fill: parent; anchors.margins: 4; spacing: 8
        Repeater {
            model: [{"page": "home", "label": "Главная", "icon": ""}, {"page": "settings", "label": "Настройки", "icon": ""}, {"page": "plugins", "label": "Плагины", "icon": ""}]
            NavIcon {
                required property var modelData
                text: modelData.icon; label: modelData.label
                selected: root.page === modelData.page
                onClicked: root.openPage(modelData.page)
            }
        }
        Rectangle { Layout.fillWidth: true; implicitHeight: 1; color: Theme.palette.line }
        ScrollView {
            Layout.fillHeight: true; Layout.fillWidth: true; clip: true; contentWidth: availableWidth
            ColumnLayout {
                Repeater {
                    model: Plugins.enabledItems
                    NavIcon {
                        required property var modelData
                        text: modelData.icon || "\uf3fc"; label: modelData.name
                        selected: root.page === "plugin:" + modelData.id
                        onClicked: root.openPage("plugin:" + modelData.id)
                    }
                }
            }
        }
        NavIcon { text: "\uf4e1"; label: "Профиль"; selected: root.page === "profile"; onClicked: root.openPage("profile") }
        NavIcon { text: "\uf40d"; label: StartupFlow.endpoint || "Сервер"; onClicked: serverMenu.popup()
            Menu { id: serverMenu
                AppMenuItem { text: "Сменить сервер"; onTriggered: StartupFlow.switchServer() }
                AppMenuItem { text: "Отключиться"; onTriggered: StartupFlow.disconnectServer() }
            }
        }
    }
}
