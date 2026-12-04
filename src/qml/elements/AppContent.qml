import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Pane {
    id: root

    background: Rectangle {
        color: "transparent"
    }

    property alias margins: scrollView.anchors.margins

    property string text: "Заголовок"
    default property alias content: contentLayout.data

    contentItem: ScrollView {
        id: scrollView

        anchors.fill: parent
        anchors.margins: 12

        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

        contentItem: Flickable {
            id: flickable

            clip: true

            contentWidth: width
            contentHeight: contentLayout.implicitHeight

            boundsBehavior: Flickable.StopAtBounds

            ColumnLayout {
                id: contentLayout

                width: flickable.width
                height: Math.max(implicitHeight, flickable.height)

                spacing: 10
            }
        }
    }
}
