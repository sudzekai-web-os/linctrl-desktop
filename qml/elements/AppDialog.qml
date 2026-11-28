import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import "."

Popup {
    id: root

    property real maximumWidth: 1200
    property real maximumHeight: 400
    property real minimumWidth: 0
    property real minimumHeight: 0

    property alias topAreaContent: topArea.data
    property alias bottomAreaContent: bottomArea.data

    default property alias dialogContent: container.data

    readonly property bool hasTopArea: topArea.children.length > 0
    readonly property bool hasBottomArea: bottomArea.children.length > 0

    parent: Overlay.overlay
    anchors.centerIn: parent

    width: Math.min(
        Math.max(minimumWidth, implicitWidth),
        maximumWidth,
        parent.width - 40
    )

    height: Math.min(
        Math.max(minimumHeight, implicitHeight),
        maximumHeight,
        parent.height - 40
    )

    implicitWidth: Math.max(
        container.implicitWidth,
        topArea.implicitWidth,
        bottomArea.implicitWidth
    ) + card.leftPadding + card.rightPadding

    implicitHeight: container.implicitHeight
        + (hasTopArea ? topArea.implicitHeight + layout.spacing : 0)
        + (hasBottomArea ? bottomArea.implicitHeight + layout.spacing : 0)
        + card.topPadding
        + card.bottomPadding

    padding: 0
    modal: true
    dim: true
    focus: true

    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    contentItem: AppCard {
        id: card

        ColumnLayout {
            id: layout

            anchors.fill: parent
            spacing: 10

            ColumnLayout {
                id: topArea

                visible: root.hasTopArea

                Layout.fillWidth: true
                Layout.fillHeight: false
                Layout.preferredHeight: implicitHeight
                Layout.minimumHeight: implicitHeight
            }

            ScrollView {
                id: scroll

                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.minimumHeight: 0
                Layout.preferredHeight: container.implicitHeight

                clip: true
                padding: 0

                contentWidth: availableWidth
                contentHeight: container.implicitHeight

                ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                ScrollBar.vertical.policy: ScrollBar.AsNeeded

                ColumnLayout {
                    id: container

                    width: scroll.availableWidth
                    height: implicitHeight

                    spacing: 0
                }
            }

            ColumnLayout {
                id: bottomArea

                visible: root.hasBottomArea

                Layout.fillWidth: true
                Layout.fillHeight: false
                Layout.preferredHeight: implicitHeight
                Layout.minimumHeight: implicitHeight
            }
        }
    }

    background: null

    Overlay.modal: Rectangle {
        color: "#80000000"
    }
}