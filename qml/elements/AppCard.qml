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

    implicitWidth: Math.max(
        elementStyle.width,
        implicitContentWidth + leftPadding + rightPadding
    )

    implicitHeight: Math.max(
        elementStyle.height,
        implicitContentHeight + topPadding + bottomPadding
    )

    padding: elementStyle.padding.all

    leftPadding: elementStyle.padding.left
    rightPadding: elementStyle.padding.right
    topPadding: elementStyle.padding.top
    bottomPadding: elementStyle.padding.bottom

    background: Rectangle {
        id: bg

        color: root.elementStyle.color
        radius: root.elementStyle.border.radius
        border.width: root.elementStyle.border.width
        border.color: root.elementStyle.border.color
    }
}