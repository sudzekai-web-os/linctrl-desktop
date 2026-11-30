import QtQuick
import QtQuick.Controls.Basic
CheckBox {
    id: control
    spacing: 8
    padding: 6
    font.pixelSize: 13
    opacity: enabled ? 1 : 0.48
    indicator: Rectangle {
        x: control.leftPadding; y: (control.height - height) / 2
        width: 18; height: 18; radius: 4
        color: control.checked ? Theme.palette.accent : Theme.palette.surface
        border.color: control.activeFocus ? Theme.palette.accent : Theme.palette.line
        border.width: control.activeFocus ? 2 : 1
        Text { anchors.centerIn: parent; text: "✓"; visible: control.checked; color: Theme.palette.onAccent; font.pixelSize: 14 }
    }
    contentItem: Text {
        text: control.text; font: control.font; color: Theme.palette.ink
        leftPadding: control.indicator.width + control.spacing
        verticalAlignment: Text.AlignVCenter
    }
}
