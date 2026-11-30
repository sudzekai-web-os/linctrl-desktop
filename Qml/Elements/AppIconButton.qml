import QtQuick
import Application

AppButton {
    id: root
    property var themeStyle: AppStyles.currentTheme.iconButton.basic
    elementStyle: root.themeStyle
}
