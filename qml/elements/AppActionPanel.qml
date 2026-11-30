import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Control {
    id: root
    default property alias actions: actions.data
    spacing: 8
    Layout.fillWidth: true
    padding: 8
    implicitHeight: actions.implicitHeight + topPadding + bottomPadding + (viewport.contentWidth > viewport.availableWidth ? 12 : 0)
    implicitWidth: actions.implicitWidth + leftPadding + rightPadding
    background: AppCard { radius: 8 }
    contentItem: ScrollView {
        id: viewport
        clip: true
        contentWidth: Math.max(availableWidth, actions.implicitWidth)
        contentHeight: actions.implicitHeight
        ScrollBar.vertical.policy: ScrollBar.AlwaysOff
        ScrollBar.horizontal.policy: contentWidth > availableWidth ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff
        RowLayout {
            id: actions
            width: implicitWidth
            spacing: root.spacing
        }
    }
}
