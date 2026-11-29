pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import "../styles"
import "../elements"
import "../services"

AppContent {
    id: root

    required property var serverRoot

    property var enabledPlugins: PluginService.getServerPlugins()

    AppHeading {
        Layout.fillWidth: true
        text: "Плагины сервера"
    }

    Repeater {
        model: PluginService.plugins

        delegate: AppCard {
            id: pluginCard

            required property var modelData

            property bool active: root.enabledPlugins.some(x => x.entryPoint === pluginCard.modelData.entryPoint)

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

                        elementStyle: Styles.currentTheme.text.muted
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
                        elementStyle: pluginCard.active ? Styles.currentTheme.button.danger : Styles.currentTheme.button.primary

                        text: pluginCard.active ? "Выключить" : "Включить"

                        onClicked: {
                            if (pluginCard.active) {
                                PluginService.disableServerPlugin(pluginCard.modelData);
                            } else {
                                PluginService.enableServerPlugin(pluginCard.modelData);
                            }

                            root.serverRoot.updatePluginPages()
                            root.enabledPlugins = PluginService.getServerPlugins();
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
