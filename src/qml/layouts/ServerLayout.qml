pragma ComponentBehavior: Bound

import QtQuick
import linctrl_desktop as Backend
import QtQuick.Controls
import QtQuick.Layouts

import "../elements"
import "../services"
import "../styles"

AppContent {
    id: root

    readonly property var server: Backend.ApplicationService.currentServer
    readonly property string name: server?.name ?? ""
    readonly property string address: server?.address ?? ""
    readonly property string username: server?.session.username ?? ""
    readonly property string role: server?.session.role ?? ""
    readonly property string jwt: server?.session.jwt ?? ""
    readonly property bool loginPhase: jwt.length === 0
    property var pages: []
    property string currentPageId: "plugins"

    property AppWebClient webClient: AppWebClient {
        server: root.server
        jwt: root.jwt
    }

    function updatePluginPages() {
        const result = [{id: "plugins", title: "Плагины",
            source: Qt.resolvedUrl("../pages/sever/ServerPluginsPage.qml")}];
        const plugins = root.server?.plugins;
        for (let i = 0; plugins && i < plugins.count; ++i) {
            const plugin = plugins.get(i);
            result.push({id: "plugin:" + plugin.entryPoint, title: plugin.title,
                source: FileService.getFileUrl(plugin.entryPoint)});
        }
        root.pages = result;
        if (!result.some(page => page.id === root.currentPageId))
            root.currentPageId = "plugins";
    }

    function refreshContent() {
        if (!root.server) {
            pageLoader.source = "";
            return;
        }
        if (root.loginPhase) {
            pageLoader.setSource(Qt.resolvedUrl("../pages/sever/LoginPage.qml"), {
                name: root.name, address: root.address
            });
            return;
        }
        const page = root.pages.find(page => page.id === root.currentPageId);
        const source = page?.source?.toString() ?? "";
        if (pageLoader.source.toString() !== source || pageLoader.status === Loader.Error)
            pageLoader.setSource(source, page && page.id !== "plugins" ? {serverRoot: root} : {});
    }

    function setContent(pageId) {
        updatePluginPages();
        root.currentPageId = pageId;
        refreshContent();
    }

    function login() {
        if (!root.server)
            return;
        root.server.session.username = "";
        root.server.session.role = "";
        root.server.session.jwt = "";
    }

    onServerChanged: {
        root.currentPageId = "plugins";
        pageLoader.source = "";
        Qt.callLater(root.updatePluginPages);
        Qt.callLater(root.refreshContent);
    }
    onLoginPhaseChanged: Qt.callLater(root.refreshContent)
    onAddressChanged: {
        if (root.loginPhase)
            Qt.callLater(root.refreshContent);
    }

    Connections {
        target: root.server?.plugins ?? null
        function onChanged() {
            root.updatePluginPages();
            root.refreshContent();
        }
    }

    Connections {
        target: root.loginPhase ? pageLoader.item : null
        function onLogin(jwt, username, role) {
            if (!root.server)
                return;
            root.server.session.username = username;
            root.server.session.role = role;
            root.server.session.jwt = jwt;
        }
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
                            text: root.username.charAt(0)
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
                root.updatePluginPages();
                root.refreshContent();
            }
        }
    }
}
