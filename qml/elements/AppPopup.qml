import QtQuick
import QtQuick.Controls.Basic
import "."
import "../styles"

Popup {
    id: root
    property var elementStyle: Styles.currentTheme.popup.basic

    width: elementStyle.width > 0 ? elementStyle.width : implicitWidth
    height: elementStyle.height > 0 ? elementStyle.height : implicitHeight

    padding: elementStyle.padding.all

    leftPadding: elementStyle.padding.left
    rightPadding: elementStyle.padding.right
    topPadding: elementStyle.padding.top
    bottomPadding: elementStyle.padding.bottom

    background: Rectangle {
        color: root.elementStyle.color
        radius: root.elementStyle.border.radius
        border.width: root.elementStyle.border.width
        border.color: root.elementStyle.border.color
    }
}
