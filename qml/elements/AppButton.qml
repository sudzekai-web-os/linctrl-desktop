pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Basic
import "../styles"

Button {
    id: root
    property var elementStyle: Styles.currentTheme.button.basic
    property Component customContent: null

    readonly property var stateStyle: !enabled ? elementStyle.disabled : down ? elementStyle.active : hovered ? elementStyle.hover : elementStyle.basic

    property alias color: bg.color
    property alias radius: bg.radius
    property alias borderWidth: bg.border.width
    property alias borderColor: bg.border.color

    hoverEnabled: true

    implicitWidth: Math.max(stateStyle.width, implicitContentWidth + leftPadding + rightPadding)

    implicitHeight: Math.max(stateStyle.height, (contentLoader.item?.implicitHeight ?? 0) + topPadding + bottomPadding)

    padding: stateStyle.padding.all

    leftPadding: stateStyle.padding.left
    rightPadding: stateStyle.padding.right
    topPadding: stateStyle.padding.top
    bottomPadding: stateStyle.padding.bottom

    font.family: stateStyle.text.family
    font.pixelSize: stateStyle.text.pixelSize

    background: Rectangle {
        id: bg
        color: root.stateStyle.color
        radius: root.stateStyle.border.radius
        border.width: root.stateStyle.border.width
        border.color: root.stateStyle.border.color
    }

    contentItem: Loader {
        id: contentLoader

        enabled: false

        sourceComponent: root.customContent !== null ? root.customContent : defaultContent
    }

    Component {
        id: defaultContent

        AppText {
            text: root.text
            font: root.font
            color: root.stateStyle.text.color

            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }
    }
}
