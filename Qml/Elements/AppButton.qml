pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Basic
import Application
import "."

Button {
    id: root
    property var elementStyle: AppStyles.currentTheme.button.normal.basic
    property Component customContent: null

    readonly property var stateStyle: !enabled ? elementStyle.disabled : down ? elementStyle.active : hovered ? elementStyle.hover : elementStyle.basic

    readonly property int stylePaddingAll: stateStyle.padding?.all ?? -1
    readonly property int stylePaddingLeft: stateStyle.padding?.left ?? 0
    readonly property int stylePaddingRight: stateStyle.padding?.right ?? 0
    readonly property int stylePaddingTop: stateStyle.padding?.top ?? 0
    readonly property int stylePaddingBottom: stateStyle.padding?.bottom ?? 0
    readonly property string styleFontFamily: stateStyle.font.family
    readonly property int styleFontPixelSize: stateStyle.font.pixelSize
    readonly property int styleFontWeight: stateStyle.font.weigth ?? Font.Normal
    readonly property color styleTextColor: stateStyle.font.color
    readonly property color styleBackgroundColor: stateStyle.color
    readonly property int styleBorderRadius: stateStyle.border.radius
    readonly property int styleBorderWidth: stateStyle.border.width
    readonly property color styleBorderColor: stateStyle.border.color

    property alias color: bg.color
    property alias radius: bg.radius
    property alias borderWidth: bg.border.width
    property alias borderColor: bg.border.color

    hoverEnabled: true

    implicitWidth: implicitContentWidth + leftPadding + rightPadding

    implicitHeight: implicitContentHeight + topPadding + bottomPadding

    // A nonnegative common padding takes precedence over style sides.
    padding: root.stylePaddingAll ?? -1

    leftPadding: root.padding >= 0 ? root.padding : (root.stylePaddingLeft ?? 0)
    rightPadding: root.padding >= 0 ? root.padding : (root.stylePaddingRight ?? 0)
    topPadding: root.padding >= 0 ? root.padding : (root.stylePaddingTop ?? 0)
    bottomPadding: root.padding >= 0 ? root.padding : (root.stylePaddingBottom ?? 0)

    font.family: root.styleFontFamily
    font.pixelSize: root.styleFontPixelSize
    font.weight: root.styleFontWeight ?? Font.Normal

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
            color: root.styleTextColor

            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }
    }
}
