import QtQuick
import Application

Text {
    id: root
    property var elementStyle: AppStyles.currentTheme.text.basic
    readonly property color styleColor: elementStyle.color
    readonly property int stylePixelSize: elementStyle.pixelSize
    readonly property string styleFamily: elementStyle.family
    readonly property int styleWeight: elementStyle.weigth ?? Font.Normal
    padding: 0
    color: root.styleColor
    font.pixelSize: root.stylePixelSize
    font.family: root.styleFamily
    font.weight: root.styleWeight
    wrapMode: Text.WordWrap
}
