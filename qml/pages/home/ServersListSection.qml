pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import "../../elements"
import "../../styles"
import "../../dialogs"
import "../../services"

ColumnLayout {
    id: root

    spacing: 10

    property var servers: {
        return JSON.parse(FileService.readAllText("appdata.json"))?.servers ?? [];
    }

    function saveServers() {
        let appData = {};

        try {
            appData = JSON.parse(FileService.readAllText("appdata.json")) ?? {};
        } catch (error) {
            console.warn(error);
        }

        appData.servers = root.servers;

        FileService.writeAllText("appdata.json", JSON.stringify(appData, null, 4));
    }

    property bool editingMode: false

    AppSubHeading {
        text: "Сервера"
    }

    AddServerDialog {
        id: addServerDialog
        onAddition: (name, address, icon) => {
            root.servers = [...root.servers,
                {
                    name: name,
                    address: address,
                    icon: icon,
                    jwt: null
                }
            ];
            root.saveServers();
            addServerDialog.close();
            MainLayoutPagesService.updatePages();
        }
    }

    Repeater {
        model: root.servers

        delegate: AppButton {
            id: btn
            required property var modelData

            Layout.fillWidth: true
            elementStyle: Styles.currentTheme.button.secondary

            borderColor: root.editingMode ? Styles.currentTheme.dangerColor : stateStyle.border.color

            color: root.editingMode && hovered ? Qt.alpha(Styles.currentTheme.dangerColor, 0.3) : root.editingMode ? Qt.alpha(Styles.currentTheme.dangerColor, 0.1) : stateStyle.color

            onClicked: {
                if (root.editingMode) {
                    root.servers = root.servers.filter(x => x.name != modelData.name);
                    root.saveServers();
                    MainLayoutPagesService.updatePages();
                    return;
                }

                MainLayoutPagesService.currentPageId = "server:" + modelData.address;
            }

            customContent: Item {
                implicitWidth: content.implicitWidth
                implicitHeight: content.implicitHeight

                ColumnLayout {
                    id: content

                    RowLayout {
                        AppIconText {
                            text: btn.modelData.icon ?? "\uF52C"
                        }
                        AppText {
                            text: btn.modelData.name
                            font.weight: Font.DemiBold
                        }
                    }

                    AppText {
                        elementStyle: Styles.currentTheme.text.muted
                        Layout.leftMargin: 24
                        text: btn.modelData.address
                    }
                }

                AppIconText {
                    elementStyle: Styles.currentTheme.iconText.danger
                    visible: btn.hovered && root.editingMode
                    anchors.centerIn: parent
                    font.pixelSize: elementStyle.pixelSize + 10
                    text: "\uF5DE"
                }
            }

            transform: Rotation {
                id: shakeRotation
                origin.x: btn.width / 2
                origin.y: btn.height / 2
                angle: 0
            }

            SequentialAnimation {
                running: root.editingMode
                loops: Animation.Infinite

                NumberAnimation {
                    target: shakeRotation
                    property: "angle"
                    to: -1.01
                    duration: 150
                    easing.type: Easing.InOutSine
                }

                NumberAnimation {
                    target: shakeRotation
                    property: "angle"
                    to: 1.01
                    duration: 150
                    easing.type: Easing.InOutSine
                }

                onStopped: shakeRotation.angle = 0
            }
        }
    }

    RowLayout {
        Layout.fillWidth: true

        AppButton {
            Layout.fillWidth: true

            elementStyle: Styles.currentTheme.button.primary

            text: "Добавить сервер"

            onClicked: addServerDialog.open()
        }

        AppIconButton {
            text: root.editingMode ? "\uF623" : "\uF5DE"
            down: root.editingMode
            onClicked: () => {
                root.editingMode = !root.editingMode;
            }
        }
    }
}
