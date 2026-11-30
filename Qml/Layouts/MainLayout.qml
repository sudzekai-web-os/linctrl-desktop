pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

import Application
import QML.Elements
import QML.Icons

GridLayout {
    id: root

    columns: 2
    Connections {
        target: PagesService

        function onCurrentPageIdChanged() {
            root.setContent(PagesService.currentPageId);
        }
    }

    function setContent(pageId) {
        let page = PagesService.getPage(pageId);

        if (!page) {
            return;
        }

        pageLoader.source = "";

        pageLoader.setSource(Qt.resolvedUrl(page.source), pageId.startsWith("server:")
            ? { serverAddress: pageId.substring(7) } : (page.properties ?? {}));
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
            color: AppStyles.currentTheme.card.basic.color
        }

        contentItem: ColumnLayout {
            id: systemPagesColumn

            spacing: 5

            Repeater {
                model: PagesService.systemPages

                delegate: AppIconButton {
                    id: button

                    required property var modelData

                    Layout.alignment: Qt.AlignHCenter

                    down: PagesService.currentPageId === button.modelData.id

                    customContent: button.modelData.icon === "" ? logoContent : null

                    text: button.modelData.icon

                    onClicked: PagesService.currentPageId = button.modelData.id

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
                        model: PagesService.serverPagesRevision >= 0 ? PagesService.getServerPages() : []

                        delegate: AppIconButton {
                            id: pageBtn

                            required property var modelData

                            Layout.alignment: Qt.AlignHCenter

                            down: PagesService.currentPageId === pageBtn.modelData.id

                            text: pageBtn.modelData.icon

                            onClicked: PagesService.currentPageId = pageBtn.modelData.id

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

        Component.onCompleted: {
            if (!PagesService.currentPageId)
                PagesService.currentPageId = "home";
            else
                root.setContent(PagesService.currentPageId);
        }
    }
}
