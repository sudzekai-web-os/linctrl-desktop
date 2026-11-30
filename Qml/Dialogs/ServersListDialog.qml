pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Application
import QML.Elements
import "../Pages/Home"

AppDialog {
    id: root

    property var addresses: AppDataService.appData.serversRevision >= 0 ? AppDataService.getServers() : []
    property var onSelection: function (address) {}

    AddServerDialog {
        id: addServerDialog
        onAddition: (name, address, icon) => {
            AppDataService.addServer(name, address, icon);
            root.onSelection(address);
        }
    }

    topAreaContent: AppHeading {
        text: "Сервера"
    }

    AppText {
        Layout.alignment: Qt.AlignHCenter
        Layout.topMargin: 10
        Layout.bottomMargin: 10
        elementStyle: AppStyles.currentTheme.text.muted
        visible: serversRepeater.count == 0
        text: "Список серверов пуст"
    }
    Repeater {
        id: serversRepeater
        model: root.addresses

        delegate: RowLayout {
            id: item
            required property var modelData

            Layout.fillWidth: true
            spacing: 5
            AppButton {
                elementStyle: AppStyles.currentTheme.button.normal.secondary
                Layout.fillWidth: true
                text: item.modelData.address

                onClicked: {
                    root.close();
                    root.onSelection(item.modelData.address);
                }
            }
            AppButton {
                elementStyle: AppStyles.currentTheme.button.normal.danger
                font.family: AppStyles.currentTheme.iconText.basic.family
                font.pixelSize: AppStyles.currentTheme.iconText.basic.pixelSize
                padding: 5

                text: "\uF5DE"

                onClicked: {
                    AppDataService.removeServerByAddress(item.modelData.address);
                }
            }
        }
    }

    bottomAreaContent: RowLayout {
        Layout.fillWidth: true
        spacing: 5

        AppButton {
            Layout.fillWidth: true
            Layout.horizontalStretchFactor: 3
            Layout.preferredWidth: implicitWidth

            elementStyle: AppStyles.currentTheme.button.normal.primary
            text: "Добавить сервер"

            onClicked: {
                root.close();
                addServerDialog.open();
            }
        }

        AppButton {
            Layout.fillWidth: true
            Layout.horizontalStretchFactor: 2
            Layout.preferredWidth: implicitWidth

            text: "Назад"
            onClicked: root.close()
        }
    }
}
