import QtQuick
import QtQuick.Layouts

ColumnLayout {
    id: root
    property string error: ""
    spacing: 12

    AppComboBox {
        id: server
        Layout.fillWidth: true
        model: ServerCatalog.items
        textRole: "endpoint"
        displayText: count ? currentText : "Серверы не добавлены"
        enabled: count > 0
    }

    DefaultButton {
        Layout.fillWidth: true
        primary: true
        enabled: server.currentIndex >= 0
        text: "Подключиться"
        onClicked: StartupFlow.chooseServer(ServerCatalog.items[server.currentIndex])
    }

    DefaultButton {
        Layout.fillWidth: true
        text: "Добавить сервер"
        onClicked: addServerDialog.open()
    }

    AddServerDialog {
        id: addServerDialog
        onServerAdded: server.currentIndex = server.count - 1
    }

    DefaultButton {
        Layout.fillWidth: true
        text: "Удалить сервер из списка"
        enabled: server.currentIndex >= 0 && server.count > 0
        onClicked: {
            const index = server.currentIndex
            root.error = ServerCatalog.remove(ServerCatalog.items[index])
            if (!root.error)
                server.currentIndex = Math.min(index, server.count - 1)
        }
    }

    AppText {
        Layout.fillWidth: true
        visible: root.error.length > 0
        text: root.error
        color: Theme.palette.accent
    }

    DefaultButton {
        Layout.fillWidth: true
        Layout.topMargin: 8
        text: "Продолжить без сервера"
        onClicked: StartupFlow.enterWorkspace()
    }
}
