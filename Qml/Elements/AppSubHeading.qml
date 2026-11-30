import QtQuick
import Application

AppText {
    id: root
    property var themeStyle: AppStyles.currentTheme.text.subHeading
    elementStyle: root.themeStyle
}