pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import Application
import QML.Elements

AppContent {
    id: root

    required property string serverAddress
    readonly property var server: ServersService.getServer(serverAddress)
    property string name: server?.name ?? ""
    property string address: server?.address ?? ""

    property string username: server?.username ?? ""
    property string role: server?.role ?? ""
    property string jwt: server?.jwt ?? ""

    property bool loginPhase: false

    property var pages: ServersService.contentPages

    function updatePluginPages() {
        ServersService.refreshContentPages();
    }

    Component.onCompleted: () => {
        updatePluginPages();
    }

    property string currentPageId: "plugins"

    Connections {
        target: WebClientService
        function onUnauthorizedChanged() {
            if (WebClientService.unauthorized && root.jwt)
                root.login()
        }
    }

    function login() {
        loginPhase = true;
        currentPageId = -1;

        ServersService.clearSession();
        root.jwt = "";
        root.username = "";
        root.role = "";
        root.loginPhase = true;

        pageLoader.source = "";
        pageLoader.setSource(Qt.resolvedUrl("../Pages/Server/LoginPage.qml"), {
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

            ServersService.setSession(jwt, username, role);

            root.loginPhase = false;
            root.setContent("plugins");
        }
    }

    function setContent(pageId) {
        if (!root.jwt) {
            login();
            return;
        }
        let page = ServersService.getContentPage(pageId);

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
                        color: AppStyles.currentTheme.source.primaryColor
                        AppSubHeading {
                            anchors.verticalCenterOffset: -3
                            anchors.centerIn: parent
                            text: root.username.length > 0 ? root.username[0] : ""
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

                            color: profileBlockHoverHandler.hovered ? AppStyles.currentTheme.source.primaryColor : elementStyle.color

                            elementStyle: AppStyles.currentTheme.text.muted
                            text: root.username
                        }
                        AppText {
                            id: roleText
                            color: profileBlockHoverHandler.hovered ? AppStyles.currentTheme.source.primaryColor : elementStyle.color
                            elementStyle: AppStyles.currentTheme.text.muted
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
