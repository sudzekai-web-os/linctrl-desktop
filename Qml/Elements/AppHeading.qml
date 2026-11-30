import QtQuick
import Application

AppText {
    id: root
    property var themeStyle: AppStyles.currentTheme.text.heading
    elementStyle: root.themeStyle
}