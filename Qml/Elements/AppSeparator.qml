import QtQuick
import QtQuick.Controls.Basic
import "."
import Application

Rectangle {
    id: root
    readonly property color styleColor: AppStyles.currentTheme.text.muted.color

    color: root.styleColor

    height: 1
}
