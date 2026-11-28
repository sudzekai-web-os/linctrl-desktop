import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import "."
import "../dialogs"
import "../elements"
import "../styles"
import "../styles/types"

AppCard {
    id: root
    width: 300

    ServersListDialog {
        id: serversListDialog
        onSelection: (address) => {
            ipAddressInput.text = address
        }
    }

    ColumnLayout {
        spacing: 5
        anchors.fill: parent

        AppText {
            Layout.alignment: Qt.AlignCenter
            text: "LinCtrl"
            font.weight: Font.Bold
            font.pixelSize: 25
        }

        AppText {
            Layout.alignment: Qt.AlignCenter
            text: "Вход"
            font.weight: Font.DemiBold
            font.pixelSize: 18
            Layout.bottomMargin: 10
        }

        Item {
            id: ipAddressContainer
            Layout.fillWidth: true
            implicitHeight: childrenRect.y + childrenRect.height

            AppTextInput {
                id: ipAddressInput
                anchors.left: parent.left
                anchors.right: parent.right
                rightPadding: 40
                placeholderText: "Ip адрес или url"
            }

            readonly property var buttonStyle: {
                let style = Styles.cloneStyle(Styles.currentTheme.button.secondary);

                for (let state of ["basic", "hover", "active", "disabled"]) {
                    style[state].text = {
                        family: Styles.currentTheme.text.icon.family,
                        pixelSize: Styles.currentTheme.text.icon.pixelSize,
                        color: style[state].text.color
                    };
                    style[state].padding = {};
                    style[state].width = 30;
                    style[state].height = 30;
                }

                return style;
            }

            AppButton {
                id: listButton
                text: "\uF479"
                x: ipAddressInput.width - 35
                y: 5

                elementStyle: ipAddressContainer.buttonStyle

                onClicked: serversListDialog.open()

                HoverHandler {
                    id: listButtonHoverHandler
                }

                AppPopup {
                    visible: listButtonHoverHandler.hovered
                    x: listButton.width + 5
                    y: (listButton.height - height) / 2

                    AppText {
                        text: "Список Ip адресов"
                    }
                }
            }
        }

        AppTextInput {
            Layout.fillWidth: true
            placeholderText: "Имя пользователя"
        }

        AppTextInput {
            Layout.fillWidth: true
            placeholderText: "Пароль"
            echoMode: TextInput.Password
        }

        AppSeparator {
            Layout.topMargin: 5
            Layout.bottomMargin: 5
        }

        AppButton {
            Layout.fillWidth: true
            elementStyle: Styles.currentTheme.button.primary
            text: "Войти"
        }
    }
}
