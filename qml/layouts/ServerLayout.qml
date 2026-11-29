pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../elements"
import "../services"
import "../styles"

AppContent {
    id: root

    property string name
    property string address

    property string username
    property string role
    property var jwt

    property bool loginPhase: false

    property var pages: [
        {
            id: 1,
            title: "Плагины",
            source: "../pages/ServerPluginsPage.qml"
        }
    ]

    function updatePluginPages() {
        let plugins = PluginService.getServerPlugins().map(x => ({
                    id: "plugin:" + x.entryPoint,
                    title: x.title,
                    source: FileService.getFileUrl(x.entryPoint)
                }));

        pages = [
            {
                id: 1,
                title: "Плагины",
                source: "../pages/ServerPluginsPage.qml"
            },
            ...plugins];
    }

    Component.onCompleted: () => {
        updatePluginPages();
    }

    property var currentPageId: pages[0].id

    property AppWebClient webClient: AppWebClient {

        jwt: root.jwt
    }

    function login() {
        loginPhase = true;
        currentPageId = -1;

        let appdata = AppDataService.load();
        let server = appdata.servers.find(x => x.name === root.name);
        server.jwt = null;
        server.username = null;
        server.role = null;
        AppDataService.update(appdata);
        root.loginPhase = true;

        pageLoader.source = "";
        pageLoader.setSource(Qt.resolvedUrl("../pages/LoginPage.qml"), {
            name: root.name,
            address: root.address
        });
    }

    Connections {
        target: root.loginPhase ? pageLoader.item : null

        function onLogin(jwt, username, role) {
            root.jwt = jwt;
            root.username = username;
            root.role = role;

            let appdata = AppDataService.load();
            let server = appdata.servers.find(x => x.name === root.name);

            if (server) {
                server.jwt = jwt;
                server.username = username;
                server.role = role;
                AppDataService.update(appdata);
            }

            root.loginPhase = false;
            root.setContent(1);
        }
    }

    function setContent(pageId) {
        if (!root.jwt) {
            login();
            return;
        }
        let page = pages.find(x => x.id == pageId);

        if (!page) {
            return;
        }

        pageLoader.source = "";
        currentPageId = pageId;
        pageLoader.setSource(Qt.resolvedUrl(page.source), {
            serverRoot: root
        });
    }

    GridLayout {
        anchors.fill: parent

        columns: 2

        RowLayout {
            id: aside
            visible: !root.loginPhase
            Layout.fillWidth: true
            Layout.fillHeight: true

            spacing: 12

            ColumnLayout {
                Layout.fillHeight: true

                Layout.minimumWidth: 200
                Layout.preferredWidth: 200
                Layout.maximumWidth: 200

                AppHeading {
                    text: root.name
                    Layout.fillWidth: true
                    wrapMode: Text.NoWrap
                    elide: Text.ElideRight
                }

                AppSeparator {
                    Layout.fillWidth: true
                    Layout.maximumWidth: parent.width - 20
                    Layout.alignment: Qt.AlignHCenter
                }

                ScrollView {
                    id: navigationScroll

                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.minimumHeight: 0
                    Layout.preferredHeight: 0

                    clip: true

                    contentWidth: availableWidth
                    contentHeight: navigationLayout.implicitHeight

                    ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                    ScrollBar.vertical.policy: ScrollBar.AsNeeded

                    ColumnLayout {
                        id: navigationLayout

                        width: navigationScroll.availableWidth
                        height: implicitHeight

                        Repeater {
                            model: root.pages

                            delegate: AppButton {
                                required property var modelData

                                Layout.fillWidth: true

                                down: root.currentPageId === modelData.id
                                text: modelData.title

                                onClicked: root.setContent(modelData.id)
                            }
                        }
                    }
                }

                AppSeparator {
                    Layout.fillWidth: true
                    Layout.maximumWidth: parent.width
                    Layout.alignment: Qt.AlignHCenter
                }

                RowLayout {
                    id: profileBlock
                    spacing: 10

                    HoverHandler {
                        id: profileBlockHoverHandler
                    }

                    TapHandler {
                        onTapped: () => {
                            profileBlockPopup.open();
                        }
                    }
                    Rectangle {
                        color: Styles.currentTheme.primaryColor
                        AppSubHeading {
                            anchors.verticalCenterOffset: -3
                            anchors.centerIn: parent
                            text: root.username[0]
                        }
                        radius: 100
                        Layout.minimumWidth: 25
                        Layout.minimumHeight: 25
                    }

                    ColumnLayout {
                        spacing: 0
                        AppText {
                            id: usernameText
                            Layout.fillWidth: true

                            color: profileBlockHoverHandler.hovered ? Styles.currentTheme.primaryColor : elementStyle.color

                            elementStyle: Styles.currentTheme.text.muted
                            text: root.username
                        }
                        AppText {
                            id: roleText
                            color: profileBlockHoverHandler.hovered ? Styles.currentTheme.primaryColor : elementStyle.color
                            elementStyle: Styles.currentTheme.text.muted
                            text: root.role
                        }
                    }

                    Item {
                        AppPopup {
                            id: profileBlockPopup
                            parent: profileBlock
                            x: parent.width
                            ColumnLayout {
                                AppButton {
                                    text: "Выйти"
                                    onClicked: () => {
                                        root.login();
                                        profileBlockPopup.close();
                                    }
                                }
                            }
                        }
                    }
                }
            }

            AppSeparator {
                Layout.fillHeight: true
                Layout.minimumWidth: 1
                Layout.preferredWidth: 1
                Layout.maximumWidth: 1
            }

            Item {
                Layout.fillHeight: true
            }
        }

        Loader {
            id: pageLoader

            Layout.column: 1
            Layout.fillWidth: true
            Layout.fillHeight: true

            Component.onCompleted: {
                root.setContent(root.currentPageId);
            }
        }
    }
}
