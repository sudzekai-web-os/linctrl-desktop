import QtQuick
import QtQuick.Controls.Basic
import "."
import Application

Popup {
    id: root
    property var elementStyle: AppStyles.currentTheme.popup.basic
    readonly property var stateStyle: !enabled ? elementStyle.disabled : elementStyle.basic

    readonly property int stylePaddingAll: stateStyle.padding?.all ?? -1
    readonly property int stylePaddingLeft: stateStyle.padding?.left ?? 0
    readonly property int stylePaddingRight: stateStyle.padding?.right ?? 0
    readonly property int stylePaddingTop: stateStyle.padding?.top ?? 0
    readonly property int stylePaddingBottom: stateStyle.padding?.bottom ?? 0
    readonly property color styleBackgroundColor: stateStyle.color
    readonly property int styleBorderRadius: stateStyle.border.radius
    readonly property int styleBorderWidth: stateStyle.border.width
    readonly property color styleBorderColor: stateStyle.border.color


    // A nonnegative common padding takes precedence over style sides.
    padding: root.stylePaddingAll ?? -1

    leftPadding: root.padding >= 0 ? root.padding : (root.stylePaddingLeft ?? 0)
    rightPadding: root.padding >= 0 ? root.padding : (root.stylePaddingRight ?? 0)
    topPadding: root.padding >= 0 ? root.padding : (root.stylePaddingTop ?? 0)
    bottomPadding: root.padding >= 0 ? root.padding : (root.stylePaddingBottom ?? 0)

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
        color: root.styleBackgroundColor
        radius: root.styleBorderRadius
        border.width: root.styleBorderWidth
        border.color: root.styleBorderColor
    }
}
