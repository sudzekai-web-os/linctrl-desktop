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

    implicitWidth: implicitContentWidth + leftPadding + rightPadding

    implicitHeight: implicitContentHeight + topPadding + bottomPadding

    // A nonnegative common padding takes precedence over style sides.
    padding: stateStyle.padding?.all ?? -1

    leftPadding: root.padding >= 0 ? root.padding : (stateStyle.padding?.left ?? 0)
    rightPadding: root.padding >= 0 ? root.padding : (stateStyle.padding?.right ?? 0)
    topPadding: root.padding >= 0 ? root.padding : (stateStyle.padding?.top ?? 0)
    bottomPadding: root.padding >= 0 ? root.padding : (stateStyle.padding?.bottom ?? 0)

    font.family: stateStyle.text.family
    font.pixelSize: stateStyle.text.pixelSize
    font.weight: stateStyle.text.weight ?? Font.Normal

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
