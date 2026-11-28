import QtQuick
import "../styles"

Text {
    property var elementStyle: Styles.currentTheme.text.basic
    padding: 0
    color: elementStyle.color
    font.pixelSize: elementStyle.pixelSize
    font.family: elementStyle.family
    wrapMode: Text.WordWrap
}
