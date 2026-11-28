pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import "../elements"
import "../styles"
import "../icons"

GridLayout {
    id: root
    columns: 2

    property string currentPage: "../pages/HomePage.qml"

    function setContent(path) {
        currentPage = path;
    }

    Pane {
        Layout.fillHeight: true
        Layout.minimumWidth: 50
        Layout.preferredWidth: 50
        Layout.maximumWidth: 50

        topPadding: 5
        padding: 0
        clip: true

        background: Rectangle {
            color: Styles.currentTheme.card.basic.color
        }

        ColumnLayout {
            width: parent.width
            spacing: 5

            Repeater {
                model: [
                    {
                        icon: "",
                        title: "Главная",
                        source: "../pages/HomePage.qml"
                    },
                    {
                        icon: "\uF77D",
                        title: "Плагины",
                        source: "../pages/PluginsPage.qml"
                    },
                    {
                        icon: "\uF3E5",
                        title: "Настройки",
                        source: "../pages/OptionsPage.qml"
                    }
                ]

                delegate: AppIconButton {
                    id: button

                    required property var modelData

                    down: root.currentPage == modelData.source
                    Layout.alignment: Qt.AlignHCenter

                    customContent: button.modelData.icon === "" ? logoContent : null

                    Component {
                        id: logoContent

                        Grid {
                            FavIcon {
                                width: 22
                                height: 22
                            }
                        }
                    }

                    text: modelData.icon

                    onClicked: root.setContent(modelData.source)

                    AppPopup {
                        parent: button
                        visible: button.hovered

                        x: button.width + 5
                        y: (button.height - height) / 2

                        AppText {
                            text: button.modelData.title
                        }
                    }
                }
            }

            AppSeparator {}
        }
    }

    Loader {
        id: pageLoader
        source: root.currentPage
        Layout.column: 1
        Layout.fillWidth: true
        Layout.fillHeight: true
    }
}
