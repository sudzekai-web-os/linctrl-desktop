import QtQuick
import QtQuick.Controls.Basic
import "."
import "../styles"

Rectangle {
    color: Styles.currentTheme.text.muted.color
    anchors.horizontalCenter: parent.horizontalCenter
    width: parent.width - 20
    height: 1
}
