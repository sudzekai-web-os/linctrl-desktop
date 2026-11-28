pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../../elements"
import "../../services"
import "../../styles"
import "../../icons"

ColumnLayout {
    id: root

    AppSubHeading {
        text: "Темы"
    }

    property var themeSources: {
        return Directory.getFiles("themes");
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
                elementStyle: Styles.currentTheme.button.basic
                down: Styles.currentTheme.source === "themes/" + btn.modelData
                property var localTheme: Theme {
                    source: {
                        "themes/" + btn.modelData;
                    }
                }

                Layout.fillWidth: true

                onClicked: {
                    Styles.currentTheme.source = btn.localTheme.source;

                    let appdataJson = {};

                    try {
                        appdataJson = JSON.parse(File.readAllText("appdata.json")) ?? {};
                    } catch (error) {
                        console.warn(error);
                    }

                    appdataJson.theme = appdataJson.theme ?? {};

                    appdataJson.theme.source = btn.localTheme.source;

                    File.writeAllText("appdata.json", JSON.stringify(appdataJson, null, 4));
                }

                customContent: ColumnLayout {
                    spacing: 0
                    RowLayout {
                        spacing: 10
                        Layout.bottomMargin: 5
                        AppCard {
                            id: preview

                            elementStyle: btn.localTheme.card.secondary

                            borderWidth: Styles.currentTheme.source === "themes/" + btn.modelData ? 2 : 1
                            borderColor: Styles.currentTheme.source === "themes/" + btn.modelData ? Styles.currentTheme.primaryColor : "#ccc"
                            leftPadding: 2
                            rightPadding: 2
                            topPadding: 2
                            bottomPadding: 2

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
                                                        elementStyle: btn.localTheme.text.icon
                                                        font.pixelSize: 12
                                                        text: "\uF77D"
                                                    }

                                                    AppIconText {
                                                        Layout.alignment: Qt.AlignHCenter
                                                        elementStyle: btn.localTheme.text.icon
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
                                                            elementStyle: btn.localTheme.text.icon
                                                            font.pixelSize: btn.localTheme.text.icon.pixelSize / 2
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

                                                    padding: 0
                                                    leftPadding: 0
                                                    rightPadding: 0
                                                    topPadding: 2
                                                    bottomPadding: 2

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

                                                    padding: 0
                                                    leftPadding: 4
                                                    rightPadding: 4
                                                    topPadding: 5
                                                    bottomPadding: 5

                                                    AppIconText {
                                                        anchors.centerIn: parent
                                                        elementStyle: btn.localTheme.text.subheading
                                                        color: btn.localTheme.button.primary.basic.text.color
                                                        font.pixelSize: btn.localTheme.text.subheading.pixelSize / 2
                                                        font.family: btn.localTheme.text.icon.family
                                                        text: "\uF3E5"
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

                        elementStyle: Styles.currentTheme.text.muted
                        text: btn.localTheme.description
                    }

                    // Палитра темы
                    RowLayout {}
                }
            }
        }
    }
}
