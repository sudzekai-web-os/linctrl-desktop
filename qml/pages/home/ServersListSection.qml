pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../../elements"
import "../../styles"

ColumnLayout {
    id: root

    spacing: 10
    AppSubHeading {
        text: "Сервера"
    }

    property bool editingMode: false

    Repeater {
        model: JSON.parse(File.readAllText("appdata.json"))?.servers ?? []

        delegate: AppButton {
            id: btn
            required property var modelData

            Layout.fillWidth: true
            elementStyle: Styles.currentTheme.button.secondary

            states: State {
                when: root.editingMode

                PropertyChanges {
                    btn.borderColor: Styles.currentTheme.dangerColor
                }
            }

            customContent: ColumnLayout {
                RowLayout {
                    AppIconText {
                        text: "\uF52C"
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
