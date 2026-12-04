pragma ComponentBehavior: Bound

import QtQuick
import linctrl_desktop as Backend
import QtQuick.Layouts
import QtQuick.Controls.Basic

import "../elements"
import "../styles"
import "../icons"
import "../services"

GridLayout {
    id: root

    columns: 2
    readonly property string pageSource: {
        if (Backend.ApplicationService.currentServer)
            return Qt.resolvedUrl("ServerLayout.qml");
        const page = Backend.ApplicationService.systemPages.find(
            page => page.id === Backend.ApplicationService.currentPageId);
        return page ? page.source : "";
    }

    Pane {
        id: sidebar

        Layout.fillHeight: true
        Layout.minimumWidth: 50
        Layout.preferredWidth: 50
        Layout.maximumWidth: 50

        padding: 0
        topPadding: 5

        clip: true

        background: Rectangle {
            color: Styles.currentTheme.card.basic.color
        }

        contentItem: ColumnLayout {
            id: systemPagesColumn

            spacing: 5

            Repeater {
                model: Backend.ApplicationService.systemPages

                delegate: AppIconButton {
                    id: button

                    required property var modelData

                    Layout.alignment: Qt.AlignHCenter

                    down: Backend.ApplicationService.currentPageId === button.modelData.id

                    customContent: button.modelData.icon === "" ? logoContent : null

                    text: button.modelData.icon

                    onClicked: Backend.ApplicationService.currentPageId = button.modelData.id

                    Component {
                        id: logoContent

                        Grid {
                            FavIcon {
                                width: 22
                                height: 22
                            }
                        }
                    }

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

            AppSeparator {
                Layout.alignment: Qt.AlignHCenter
                Layout.preferredWidth: parent.width - 20
            }

            ScrollView {
                id: serversScroll

                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.minimumHeight: 0

                clip: true

                contentWidth: availableWidth
                contentHeight: col.implicitHeight

                ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                ColumnLayout {
                    id: col

                    width: serversScroll.availableWidth
                    height: implicitHeight

                    spacing: 5

                    Repeater {
                        model: Backend.ApplicationService.serverPages

                        delegate: AppIconButton {
                            id: pageBtn

                            required property var modelData

                            Layout.alignment: Qt.AlignHCenter

                            down: Backend.ApplicationService.currentPageId === pageBtn.modelData.id

                            text: pageBtn.modelData.icon

                            onClicked: Backend.ApplicationService.currentPageId = pageBtn.modelData.id

                            AppPopup {
                                parent: pageBtn
                                visible: pageBtn.hovered

                                x: pageBtn.width + 5
                                y: (pageBtn.height - height) / 2

                                AppText {
                                    text: pageBtn.modelData.title
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Loader {
        id: pageLoader

        Layout.column: 1
        Layout.fillWidth: true
        Layout.fillHeight: true

        source: root.pageSource
    }
}
