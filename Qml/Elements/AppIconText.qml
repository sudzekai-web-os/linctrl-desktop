import QtQuick
import Application

AppText {
    id: root
    property var themeStyle: AppStyles.currentTheme.iconText.basic
    elementStyle: root.themeStyle
}
