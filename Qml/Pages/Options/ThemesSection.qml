pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import Application
import QML.Elements
import QML.Icons

ColumnLayout {
    id: root

    AppSubHeading {
        text: "Темы"
    }

    readonly property var themeSources: DirectoryService.getFiles(DirectoryService.applicationPath + "/themes")

    // Preserve the original preview's style shape while themes are stored as JSON.
    function previewFor(path) {
        try {
            const theme = JSON.parse(FileService.readAllText(path))
            const font = (color, size, family) => ({
                color: color,
                pixelSize: size,
                family: family,
                weigth: Font.Normal
            })
            const card = (color) => ({
                color: color,
                padding: { all: -1, left: 12, right: 12, top: 12, bottom: 12 },
                border: { width: 0, color: "transparent", radius: theme.borderRadius }
            })
            return {
                name: theme.name,
                description: theme.description,
                primaryColor: theme.primaryColor,
                successColor: theme.successColor,
                dangerColor: theme.dangerColor,
                informationColor: theme.informationColor,
                warningColor: theme.warningColor,
                backgroundColor: theme.backgroundColor,
                foregroundColor: theme.foregroundColor,
                card: {
                    basic: card(theme.surfaceColor),
                    secondary: card(theme.backgroundColor)
                },
                button: {
                    basic: { hover: { color: theme.hoverColor } },
                    primary: { basic: { color: theme.primaryColor,
                        text: { color: theme.alternativeForegroundColor } } },
                    secondary: { basic: { color: theme.borderColor } }
                },
                text: {
                    heading: font(theme.foregroundColor, theme.headingSize, theme.fontFamily),
                    subheading: font(theme.foregroundColor, theme.subheadingSize, theme.fontFamily),
                    muted: font(theme.mutedColor, theme.fontSize, theme.fontFamily)
                },
                iconText: {
                    basic: font(theme.foregroundColor, theme.iconSize, theme.iconsFontFamily)
                }
            }
        } catch (error) {
            console.warn("Не удалось загрузить тему:", path, error)
            return null
        }
    }

    GridLayout {
        id: themesGrid

        Layout.fillWidth: true
        Layout.fillHeight: true
        property int minColumnWidth: 300

        columnSpacing: 8
        rowSpacing: 8

        columns: Math.max(1, Math.floor((width + columnSpacing) / (minColumnWidth + columnSpacing)))

        uniformCellWidths: true
        uniformCellHeights: true

        flow: GridLayout.LeftToRight

        Repeater {
            model: root.themeSources

            delegate: AppButton {
                id: btn
                required property var modelData

                Layout.columnSpan: 1
                Layout.fillHeight: true
                elementStyle: AppStyles.currentTheme.button.normal.basic
                readonly property string themePath: "themes/" + String(btn.modelData).replace(/\\/g, "/").split("/").pop()
                readonly property var localTheme: root.previewFor(btn.modelData)
                down: AppDataService.appData.theme.source === btn.themePath

                Layout.fillWidth: true

                onClicked: {
                    AppDataService.appData.theme.source = btn.themePath
                    AppStyles.reloadTheme()
                }

                customContent: ColumnLayout {
                    spacing: 0
                    RowLayout {
                        spacing: 10
                        Layout.bottomMargin: 5
                        AppCard {
                            id: preview

                            elementStyle: btn.localTheme.card.secondary

                            borderWidth: AppDataService.appData.theme.source === btn.themePath ? 2 : 1
                            borderColor: AppDataService.appData.theme.source === btn.themePath ? AppStyles.currentTheme.source.primaryColor : "#ccc"
                            
                            padding: 2

                            clip: true

                            Layout.fillWidth: true
                            Layout.preferredHeight: contents.implicitHeight + 20

                            ColumnLayout {
                                id: contents
                                anchors.fill: parent
                                spacing: 0

                                GridLayout {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true

                                    columns: 2
                                    Pane {
                                        Layout.fillHeight: true

                                        padding: 5
                                        background: Rectangle {
                                            color: btn.localTheme.card.basic.color
                                            topLeftRadius: preview.radius
                                            bottomLeftRadius: preview.radius

                                            topRightRadius: 0
                                            bottomRightRadius: 0
                                        }

                                        ColumnLayout {
                                            Layout.fillHeight: true
                                            Layout.alignment: Qt.AlignHCenter
                                            spacing: 8

                                            Repeater {
                                                model: ObjectModel {
                                                    Rectangle {
                                                        radius: 4
                                                        color: btn.localTheme.button.basic.hover.color

                                                        width: 16
                                                        height: 16
                                                        FavIcon {
                                                            anchors.centerIn: parent
                                                            width: 12
                                                            height: 12
                                                        }
                                                    }

                                                    AppIconText {
                                                        Layout.alignment: Qt.AlignHCenter
                                                        elementStyle: btn.localTheme.iconText.basic
                                                        font.pixelSize: 12
                                                        text: "\uF77D"
                                                    }

                                                    AppIconText {
                                                        Layout.alignment: Qt.AlignHCenter
                                                        elementStyle: btn.localTheme.iconText.basic
                                                        font.pixelSize: 12
                                                        text: "\uF3E5"
                                                    }
                                                }
                                            }

                                            AppSeparator {
                                                color: btn.localTheme.text.muted.color
                                                Layout.preferredWidth: parent.width
                                            }
                                        }
                                    }

                                    Pane {
                                        Layout.fillHeight: true
                                        Layout.fillWidth: true

                                        background: Rectangle {
                                            color: "transparent"
                                        }

                                        padding: 6
                                        ColumnLayout {
                                            anchors.fill: parent
                                            spacing: 0

                                            AppHeading {
                                                elementStyle: btn.localTheme.text.heading
                                                font.pixelSize: btn.localTheme.text.heading.pixelSize / 2
                                                text: "LinCtrl"
                                            }

                                            AppSubHeading {
                                                elementStyle: btn.localTheme.text.subheading
                                                font.pixelSize: btn.localTheme.text.subheading.pixelSize / 2
                                                color: btn.localTheme.text.muted.color
                                                text: "Управление серверами"
                                            }

                                            AppCard {
                                                elementStyle: btn.localTheme.card.basic
                                                Layout.fillWidth: true

                                                leftPadding: 5
                                                rightPadding: 5
                                                topPadding: 5
                                                bottomPadding: 5

                                                ColumnLayout {
                                                    anchors.fill: parent
                                                    spacing: 3
                                                    RowLayout {
                                                        Layout.fillWidth: true

                                                        AppIconText {
                                                            elementStyle: btn.localTheme.iconText.basic
                                                            font.pixelSize: btn.localTheme.iconText.basic.pixelSize / 2
                                                            text: "\uF52C"
                                                        }

                                                        AppHeading {
                                                            elementStyle: btn.localTheme.text.heading
                                                            font.pixelSize: btn.localTheme.text.heading.pixelSize / 2
                                                            text: "Raspberry Pi home"
                                                        }

                                                        Item {
                                                            Layout.fillWidth: true
                                                        }

                                                        Rectangle {
                                                            Layout.preferredHeight: 5
                                                            Layout.preferredWidth: 5
                                                            Layout.alignment: Qt.AlignRight | Qt.AlignVCenter

                                                            radius: 100
                                                            color: btn.localTheme.successColor
                                                        }
                                                    }

                                                    AppSubHeading {
                                                        elementStyle: btn.localTheme.text.subheading
                                                        font.pixelSize: btn.localTheme.text.subheading.pixelSize / 2
                                                        color: btn.localTheme.text.muted.color
                                                        Layout.leftMargin: 16
                                                        text: "192.168.0.1:5199"
                                                    }
                                                }
                                            }
                                            RowLayout {
                                                Layout.fillWidth: true

                                                AppCard {
                                                    radius: 6
                                                    Layout.fillWidth: true
                                                    color: btn.localTheme.button.primary.basic.color

                                                    padding: 2

                                                    AppSubHeading {
                                                        anchors.centerIn: parent
                                                        elementStyle: btn.localTheme.text.subheading
                                                        color: btn.localTheme.button.primary.basic.text.color
                                                        font.pixelSize: btn.localTheme.text.subheading.pixelSize / 2
                                                        text: "Добавить сервер"
                                                    }
                                                }
                                                AppCard {
                                                    color: btn.localTheme.button.secondary.basic.color
                                                    radius: 6

                                                    padding: 4

                                                    AppIconText {
                                                        anchors.centerIn: parent
                                                        elementStyle: btn.localTheme.iconText.basic
                                                        font.pixelSize: btn.localTheme.iconText.basic.pixelSize / 2
                                                        text: "\uF5DE"
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }

                        ColumnLayout {
                            spacing: 5
                            Repeater {
                                model: [btn.localTheme.primaryColor, btn.localTheme.successColor, btn.localTheme.dangerColor, btn.localTheme.informationColor, btn.localTheme.warningColor, btn.localTheme.backgroundColor, btn.localTheme.foregroundColor]

                                delegate: Rectangle {
                                    required property color modelData

                                    Layout.preferredWidth: 14
                                    Layout.preferredHeight: 14
                                    border.width: 1
                                    border.color: "#ccc"
                                    radius: 7
                                    color: modelData
                                }
                            }
                        }
                    }

                    AppSubHeading {
                        text: btn.localTheme.name
                    }

                    AppText {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 0
                        Layout.minimumWidth: 0
                        Layout.preferredHeight: implicitHeight

                        elementStyle: AppStyles.currentTheme.text.muted
                        text: btn.localTheme.description
                    }

                    // Палитра темы
                    RowLayout {}
                }
            }
        }
    }
}
