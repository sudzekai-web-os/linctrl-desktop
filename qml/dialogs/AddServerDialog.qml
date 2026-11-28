import QtQuick
import QtQuick.Layouts
import "."
import "../elements"
import "../styles"

AppDialog {
        property var onAddition: function(address) {}
        property var onBackBtnClicked: function() {}

        id: root

        topAreaContent: AppHeading {
            text: "Добавить сервер"
        }

        AppTextInput {
            id: input
            placeholderText: "Ip адрес или url"
        }

        bottomAreaContent: RowLayout {
            Layout.fillWidth: true
            spacing: 5

            AppButton {
                Layout.fillWidth: true
                Layout.preferredWidth: 3
                Layout.minimumWidth: 0

                elementStyle: Styles.currentTheme.button.primary
                text: "Добавить"

                onClicked: {
                    root.onAddition(input.text)
                    root.close()
                }
            }

            AppButton {
                Layout.fillWidth: true
                Layout.preferredWidth: 2
                Layout.minimumWidth: 0

                text: "Назад"
                onClicked: root.onBackBtnClicked()
            }
        }
    }