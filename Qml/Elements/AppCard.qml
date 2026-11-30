import QtQuick
import QtQuick.Controls.Basic
import Application

Pane {
    id: root

    property var elementStyle: AppStyles.currentTheme.card.basic

    readonly property int stylePaddingAll: elementStyle.padding?.all ?? -1
    readonly property int stylePaddingLeft: elementStyle.padding?.left ?? 0
    readonly property int stylePaddingRight: elementStyle.padding?.right ?? 0
    readonly property int stylePaddingTop: elementStyle.padding?.top ?? 0
    readonly property int stylePaddingBottom: elementStyle.padding?.bottom ?? 0
    readonly property color styleBackgroundColor: elementStyle.color
    readonly property int styleBorderRadius: elementStyle.border.radius
    readonly property int styleBorderWidth: elementStyle.border.width
    readonly property color styleBorderColor: elementStyle.border.color

    property alias color: bg.color
    property alias radius: bg.radius
    property alias borderWidth: bg.border.width
    property alias borderColor: bg.border.color

    implicitWidth: implicitContentWidth + leftPadding + rightPadding

    implicitHeight: implicitContentHeight + topPadding + bottomPadding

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
        id: bg

        color: root.styleBackgroundColor
        radius: root.styleBorderRadius
        border.width: root.styleBorderWidth
        border.color: root.styleBorderColor
    }
}