import QtQuick
import QtQuick.Controls.Basic
import "../styles"

Pane {
    id: root

    property var elementStyle: Styles.currentTheme.card.basic

    property alias color: bg.color
    property alias radius: bg.radius
    property alias borderWidth: bg.border.width
    property alias borderColor: bg.border.color

    implicitWidth: implicitContentWidth + leftPadding + rightPadding

    implicitHeight: implicitContentHeight + topPadding + bottomPadding

    // A nonnegative common padding takes precedence over style sides.
    padding: elementStyle.padding?.all ?? -1

    leftPadding: root.padding >= 0 ? root.padding : (elementStyle.padding?.left ?? 0)
    rightPadding: root.padding >= 0 ? root.padding : (elementStyle.padding?.right ?? 0)
    topPadding: root.padding >= 0 ? root.padding : (elementStyle.padding?.top ?? 0)
    bottomPadding: root.padding >= 0 ? root.padding : (elementStyle.padding?.bottom ?? 0)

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

        color: root.elementStyle.color
        radius: root.elementStyle.border.radius
        border.width: root.elementStyle.border.width
        border.color: root.elementStyle.border.color
    }
}
