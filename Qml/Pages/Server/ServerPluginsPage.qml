pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import Application
import QML.Elements

AppContent {
    id: root

    required property var serverRoot

    property int pluginsRevision: 0

    AppHeading {
        Layout.fillWidth: true
        text: "Плагины сервера"
    }

    Repeater {
        model: PluginService.plugins

        delegate: AppCard {
            id: pluginCard

            required property var modelData

            property bool active: root.pluginsRevision >= 0 && ServersService.isPluginEnabled(pluginCard.modelData)

            Layout.fillWidth: true

            ColumnLayout {
                anchors.fill: parent

                RowLayout {
                    Layout.fillWidth: true

                    AppIconText {
                        text: pluginCard.modelData?.icon ?? ""
                    }

                    AppHeading {
                        text: pluginCard.modelData?.title ?? ""
                    }

                    AppText {
                        Layout.alignment: Qt.AlignBottom
                        Layout.bottomMargin: 3

                        elementStyle: AppStyles.currentTheme.text.muted
                        text: pluginCard.modelData?.entryPoint ?? ""
                    }
                }

                AppText {
                    Layout.fillWidth: true
                    wrapMode: Text.Wrap
                    text: pluginCard.modelData?.description ?? ""
                }
                RowLayout {
                    Item {
                        Layout.fillWidth: true
                    }
                    AppButton {
                        elementStyle: pluginCard.active ? AppStyles.currentTheme.button.normal.danger : AppStyles.currentTheme.button.normal.primary

                        text: pluginCard.active ? "Выключить" : "Включить"

                        onClicked: {
                            if (pluginCard.active) {
                                ServersService.removePlugin(pluginCard.modelData);
                            } else {
                                ServersService.addPlugin(pluginCard.modelData);
                            }

                            root.serverRoot.updatePluginPages()
                            root.pluginsRevision++;
                        }
                    }
                }
            }
        }
    }

    Item {
        Layout.fillHeight: true
    }
}
