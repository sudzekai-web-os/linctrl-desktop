pragma ComponentBehavior: Bound

import QtQuick
import linctrl_desktop as Backend
import QtQuick.Layouts

import "../../styles"
import "../../elements"
import "../../services"

AppContent {
    id: root

    readonly property var enabledPlugins: Backend.ApplicationService.currentServer?.plugins ?? null
    property int pluginsRevision: 0

    Connections {
        target: root.enabledPlugins
        function onChanged() { root.pluginsRevision++; }
    }

    function isEnabled(entryPoint) {
        const revision = root.pluginsRevision;
        for (let i = 0; root.enabledPlugins && i < root.enabledPlugins.count; ++i) {
            if (root.enabledPlugins.get(i).entryPoint === entryPoint)
                return true;
        }
        return false;
    }

    AppHeading {
        Layout.fillWidth: true
        text: "Плагины сервера"
    }

    Repeater {
        model: PluginService.plugins

        delegate: AppCard {
            id: pluginCard

            required property var modelData

            property bool active: root.isEnabled(pluginCard.modelData.entryPoint)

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
