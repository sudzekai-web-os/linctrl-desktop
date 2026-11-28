import QtQuick
import QtQuick.Layouts
import "."
import "../elements"
import "../styles"
import "../styles/types"

AppDialog {
    id: root

    property var addresses: ["192.168.0.3:5199"]
    property var onSelection: function (address) {}

    AddServerDialog {
        id: addServerDialog
        onAddition: address => {
            root.addresses = [...root.addresses, address];
            root.onSelection(address);
        }

        onBackBtnClicked: () => {
            addServerDialog.close();
            root.open();
        }
    }

    topAreaContent: AppHeading {
        text: "Сервера"
    }

    AppText {
        Layout.alignment: Qt.AlignHCenter
        Layout.topMargin: 10
        Layout.bottomMargin: 10
        elementStyle: Styles.currentTheme.text.muted
        visible: root.addresses.length == 0
        text: "Список серверов пуст"
    }
    Repeater {
        model: root.addresses

        delegate: RowLayout {
            Layout.fillWidth: true
            spacing: 5
            AppButton {
                elementStyle: Styles.currentTheme.button.secondary
                Layout.fillWidth: true
                text: modelData

                onClicked: {
                    root.close();
                    root.onSelection(modelData);
                }
            }
            AppButton {
                elementStyle: {
                    let style = Styles.cloneStyle(Styles.currentTheme.button.danger);

                    for (let state of ["basic", "hover", "active", "disabled"]) {
                        style[state].text = {
                            family: Styles.currentTheme.text.icon.family,
                            pixelSize: Styles.currentTheme.text.icon.pixelSize,
                            color: style[state].text.color
                        };
                        style[state].padding = {
                            all: 5,
                            top: 7,
                            bottom: 7
                        };
                    }

                    return style;
                }

                text: "\uF5DE"

                onClicked: {
                    root.addresses = root.addresses.filter(address => address !== modelData);
                }
            }
        }
    }

    bottomAreaContent: RowLayout {
        Layout.fillWidth: true
        spacing: 5

        AppButton {
            Layout.fillWidth: true
            Layout.horizontalStretchFactor: 3
            Layout.preferredWidth: implicitWidth

            elementStyle: Styles.currentTheme.button.primary
            text: "Добавить сервер"

            onClicked: {
                root.close();
                addServerDialog.open();
            }
        }

        AppButton {
            Layout.fillWidth: true
            Layout.horizontalStretchFactor: 2
            Layout.preferredWidth: implicitWidth

            text: "Назад"
            onClicked: root.close()
        }
    }
}
