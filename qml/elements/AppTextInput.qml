import QtQuick
import QtQuick.Controls.Basic
import "."
import "../styles"

TextField {
    id: root

    property var elementStyle: Styles.currentTheme.textInput.basic

    readonly property var stateStyle: !enabled ? elementStyle.disabled : activeFocus ? elementStyle.active : hovered ? elementStyle.hover : elementStyle.basic

    hoverEnabled: true

    implicitWidth: stateStyle.width > 0 ? stateStyle.width : 200

    implicitHeight: stateStyle.height > 0 ? stateStyle.height : Math.max(contentHeight, font.pixelSize) + topPadding + bottomPadding

    padding: stateStyle.padding.all

    leftPadding: stateStyle.padding.left
    rightPadding: stateStyle.padding.right
    topPadding: stateStyle.padding.top
    bottomPadding: stateStyle.padding.bottom

    color: stateStyle.text.color
    placeholderTextColor: Styles.currentTheme.mutedColor
    selectionColor: Styles.currentTheme.primaryColor
    selectedTextColor: Styles.currentTheme.foregroundColor

    font.family: stateStyle.text.family
    font.pixelSize: stateStyle.text.pixelSize
    font.weight: stateStyle.text.weight

    background: Rectangle {
        color: root.stateStyle.color
        radius: root.stateStyle.border.radius
        border.width: root.stateStyle.border.width
        border.color: root.stateStyle.border.color
    }
}
