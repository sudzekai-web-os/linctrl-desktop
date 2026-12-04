pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import "../elements"
import "../styles"

AppDialog {
    id: root
    title: "Добавить сервер"
    signal addition(string name, string address, string icon)

    onVisibleChanged: {
        if (!visible) {
            nameInput.text = "";
            addressInput.text = "";
            iconInput.currentIndex = 0;
        }
    }

    ColumnLayout {
        Layout.fillWidth: true

        AppTextInput {
            Layout.fillWidth: true
            id: nameInput
            placeholderText: "Название"
        }

        AppTextInput {
            Layout.fillWidth: true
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

            elementStyle: Styles.currentTheme.button.primary
            text: "Добавить"
            enabled: nameInput.text.trim().length > 0 && addressInput.text.trim().length > 0

            onClicked: {
                root.addition(nameInput.text.trim(), addressInput.text.trim(), iconInput.currentText);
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
