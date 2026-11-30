pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Application
import QML.Elements

AppDialog {
    id: root
    property var onAddition: function (name, address) {}

    topAreaContent: AppSubHeading {
        text: "Добавить сервер"
    }

    ColumnLayout {
        Layout.fillWidth: true

        AppTextInput {
            id: nameInput
            placeholderText: "Название"
        }

        AppTextInput {
            id: addressInput
            placeholderText: "Ip адрес или url"
        }
        RowLayout {
            spacing: 10

            AppText {
                text: "Иконка:"
            }

            AppComboBox {
                id: iconInput
                Layout.fillWidth: true
                model: ["\uF52C", "\uF40F", "\uF40E", "\uF412", "\uF8C4", "\uF8BE", "\uF6A8", "\uF6A6", "\uF2D6", "\uF2D5", "\uF2C1", "\uF29E", "\uF6EC", "\uF6EB", "\uF5C3"]
                customDelegate: AppIconText {
                    property var modelData
                    text: modelData
                }
                customContent: AppIconText {
                    text: iconInput.model[iconInput.currentIndex]
                }
            }
        }
    }

    bottomAreaContent: RowLayout {
        Layout.fillWidth: true
        spacing: 5

        AppButton {
            Layout.fillWidth: true
            Layout.preferredWidth: 3
            Layout.minimumWidth: 0

            elementStyle: AppStyles.currentTheme.button.normal.primary
            text: "Добавить"

            onClicked: {
                root.onAddition(nameInput.text, addressInput.text, iconInput.currentText);
                nameInput.text = "";
                addressInput.text = "";
                iconInput.currentIndex = 0;

                root.close();
            }
        }

        AppButton {
            Layout.fillWidth: true
            Layout.preferredWidth: 2
            Layout.minimumWidth: 0

            text: "Назад"
            onClicked: root.close()
        }
    }
}
