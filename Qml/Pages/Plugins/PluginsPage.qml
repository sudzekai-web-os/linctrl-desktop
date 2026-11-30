pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Application
import QML.Elements

AppContent {
    id: root

    Component.onCompleted: () => {
        PluginService.loadPlugins();
    }

    AppHeading {
        Layout.fillWidth: true
        text: "Все плагины"
    }

    ColumnLayout {
        Layout.fillWidth: true

        Repeater {
            model: PluginService.plugins

            delegate: AppCard {
                id: pluginCard

                required property var modelData

                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent

                    RowLayout {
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
                            text: pluginCard.modelData.entryPoint
                        }
                    }

                    AppText {
                        text: pluginCard.modelData?.description ?? ""
                    }
                }
            }
        }

        AppButton {
            text: "Перезагрузить"
            Layout.fillWidth: true
            onClicked: () => {
                PluginService.loadPlugins();
            }
            elementStyle: AppStyles.currentTheme.button.normal.primary
        }
    }

    Item {
        Layout.fillHeight: true
    }
}
