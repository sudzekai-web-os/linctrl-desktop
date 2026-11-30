pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import Application
import "."

ComboBox {
    id: root

    property var elementStyle: AppStyles.currentTheme.comboBox.basic

    property Component customDelegate: null
    property Component customContent: null

    readonly property var stateStyle: !enabled ? elementStyle.disabled : down ? elementStyle.active : hovered ? elementStyle.hover : elementStyle.basic

    readonly property int stylePaddingAll: stateStyle.padding?.all ?? -1
    readonly property int stylePaddingLeft: stateStyle.padding?.left ?? 0
    readonly property int stylePaddingRight: stateStyle.padding?.right ?? 0
    readonly property int stylePaddingTop: stateStyle.padding?.top ?? 0
    readonly property int stylePaddingBottom: stateStyle.padding?.bottom ?? 0
    readonly property string styleFontFamily: stateStyle.font.family
    readonly property int styleFontPixelSize: stateStyle.font.pixelSize
    readonly property int styleFontWeight: stateStyle.font.weigth
    readonly property color styleTextColor: stateStyle.font.color
    readonly property color styleBackgroundColor: stateStyle.color
    readonly property int styleBorderRadius: stateStyle.border.radius
    readonly property int styleBorderWidth: stateStyle.border.width
    readonly property color styleBorderColor: stateStyle.border.color
    readonly property color styleOptionHoverColor: AppStyles.currentTheme.source.hoverColor
    readonly property int styleOptionRadius: AppStyles.currentTheme.source.borderRadius

    hoverEnabled: true

    // A nonnegative common padding takes precedence over style sides.
    padding: root.stylePaddingAll ?? -1

    leftPadding: root.padding >= 0 ? root.padding : (root.stylePaddingLeft ?? 0)
    rightPadding: (root.padding >= 0 ? root.padding : (root.stylePaddingRight ?? 0)) + (indicator?.width ?? 0) + spacing
    topPadding: root.padding >= 0 ? root.padding : (root.stylePaddingTop ?? 0)
    bottomPadding: root.padding >= 0 ? root.padding : (root.stylePaddingBottom ?? 0)

    font.family: root.styleFontFamily
    font.pixelSize: root.styleFontPixelSize
    font.weight: root.styleFontWeight

    // Keep common padding authoritative, even over explicitly assigned sides.
    Binding {
        when: root.padding >= 0
        restoreMode: Binding.RestoreBindingOrValue
        root.leftPadding: root.padding
        root.rightPadding: root.padding + (root.indicator?.width ?? 0) + root.spacing
        root.topPadding: root.padding
        root.bottomPadding: root.padding
    }

    background: Rectangle {
        color: root.styleBackgroundColor
        radius: root.styleBorderRadius
        border.width: root.styleBorderWidth
        border.color: root.styleBorderColor
    }

    contentItem: Loader {
        id: contentLoader

        sourceComponent: root.customContent ?? defaultContent

        Binding {
            target: contentLoader.item
            property: "modelData"
            value: root.currentValue
            when: contentLoader.item !== null && "modelData" in contentLoader.item
        }
    }

    Component {
        id: defaultContent

        AppText {
            text: root.displayText
            font: root.font
            color: root.styleTextColor

            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
            wrapMode: Text.NoWrap
        }
    }

    indicator: AppIconText {
        x: root.width - width - (root.padding >= 0 ? root.padding : (root.stylePaddingRight ?? 0))
        y: (root.height - height) / 2

        color: root.styleTextColor
        text: root.popup.visible ? "\uF286" : "\uF282"
    }

    delegate: ItemDelegate {
        id: option

        required property var modelData
        required property int index

        width: ListView.view?.width ?? root.width
        highlighted: root.highlightedIndex === index

        contentItem: Loader {
            id: delegateLoader

            sourceComponent: root.customDelegate ?? defaultDelegate

            Binding {
                target: delegateLoader.item
                property: "modelData"
                value: option.modelData
                when: delegateLoader.item !== null && "modelData" in delegateLoader.item
            }

            Binding {
                target: delegateLoader.item
                property: "index"
                value: option.index
                when: delegateLoader.item !== null && "index" in delegateLoader.item
            }
        }

    background: Rectangle {
            color: option.highlighted ? root.styleOptionHoverColor : "transparent"

            radius: root.styleOptionRadius
        }
    }

    Component {
        id: defaultDelegate

        AppText {
            property var modelData

            text: modelData ?? ""
            verticalAlignment: Text.AlignVCenter
        }
    }

    popup: AppPopup {
        y: root.height + 4
        x: (root.width - width) / 2
        height: Math.min(250, content.implicitHeight) + topPadding + bottomPadding
        width: Math.max(root.width, content.implicitWidth) + leftPadding + rightPadding

        contentItem: ScrollView {
            id: content

            clip: true

            GridLayout {
                property real itemWidth: repeater.itemAt(0)?.implicitWidth ?? root.width

                columns: itemWidth * 3 <= root.width + 10 ? 3 : 1

                Repeater {
                    id: repeater
                    model: root.delegateModel
                }
            }
        }
    }
}
