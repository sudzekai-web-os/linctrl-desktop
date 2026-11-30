pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import Application
import QML.Elements
import "."

ColumnLayout {
    id: root

    spacing: 10

    property bool editingMode: false

    AppSubHeading {
        text: "Сервера"
    }

    AddServerDialog {
        id: addServerDialog
        onAddition: (name, address, icon) => {
            AppDataService.addServer(name, address, icon)
            addServerDialog.close()
        }
    }

    Repeater {
        model: AppDataService.appData.serversRevision >= 0 ? AppDataService.getServers() : []

        delegate: AppButton {
            id: btn
            required property var modelData

            Layout.fillWidth: true
            elementStyle: AppStyles.currentTheme.button.normal.secondary

            borderColor: root.editingMode ? AppStyles.currentTheme.source.dangerColor : stateStyle.border.color

            color: root.editingMode && hovered ? Qt.alpha(AppStyles.currentTheme.source.dangerColor, 0.3) : root.editingMode ? Qt.alpha(AppStyles.currentTheme.source.dangerColor, 0.1) : stateStyle.color

            onClicked: {
                if (root.editingMode) {
                    AppDataService.removeServerByAddress(btn.modelData.address)
                    return;
                }

                PagesService.currentPageId = "server:" + modelData.address;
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
                        elementStyle: AppStyles.currentTheme.text.muted
                        Layout.leftMargin: 24
                        text: btn.modelData.address
                    }
                }

                AppIconText {
                    elementStyle: AppStyles.currentTheme.iconText.danger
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

            elementStyle: AppStyles.currentTheme.button.normal.primary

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
