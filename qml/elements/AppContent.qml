import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Pane {
    id: root

    padding: 12

    background: Rectangle {
        color: "transparent"
    }

    property string text: "Заголовок"
    default property alias content: contentLayout.data

    contentItem: ColumnLayout {
        spacing: 5

        AppHeading {
            Layout.fillWidth: true
            text: root.text
        }

        ScrollView {
            id: scrollView

            Layout.fillWidth: true
            Layout.fillHeight: true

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
                    height: implicitHeight

                    spacing: 10
                }
            }
        }
    }
}