import QtQuick
import QtQuick.Controls.Basic
import "."
import "../styles"

TextField {
    id: root

    property var elementStyle: Styles.currentTheme.textInput.basic

    readonly property var stateStyle: !enabled ? elementStyle.disabled : activeFocus ? elementStyle.active : hovered ? elementStyle.hover : elementStyle.basic

    hoverEnabled: true

    implicitWidth: 200

    implicitHeight: Math.max(contentHeight, font.pixelSize) + topPadding + bottomPadding

    // A nonnegative common padding takes precedence over style sides.
    padding: stateStyle.padding?.all ?? -1

    leftPadding: root.padding >= 0 ? root.padding : (stateStyle.padding?.left ?? 0)
    rightPadding: root.padding >= 0 ? root.padding : (stateStyle.padding?.right ?? 0)
    topPadding: root.padding >= 0 ? root.padding : (stateStyle.padding?.top ?? 0)
    bottomPadding: root.padding >= 0 ? root.padding : (stateStyle.padding?.bottom ?? 0)

    color: stateStyle.text.color
    placeholderTextColor: Styles.currentTheme.placeholderColor
    selectionColor: Styles.currentTheme.selectionColor
    selectedTextColor: Styles.currentTheme.selectedTextColor

    font.family: stateStyle.text.family
    font.pixelSize: stateStyle.text.pixelSize
    font.weight: stateStyle.text.weight

    // Keep common padding authoritative, even over explicitly assigned sides.
    Binding {
        when: root.padding >= 0
        restoreMode: Binding.RestoreBindingOrValue
        root.leftPadding: root.padding
        root.rightPadding: root.padding
        root.topPadding: root.padding
        root.bottomPadding: root.padding
    }

    background: Rectangle {
        color: root.stateStyle.color
        radius: root.stateStyle.border.radius
        border.width: root.stateStyle.border.width
        border.color: root.stateStyle.border.color
    }
}
