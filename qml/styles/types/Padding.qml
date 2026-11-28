import QtQuick
import "."

QtObject {
    id: root

    property int all: 0
    property int left: root.all
    property int right: root.all
    property int top: root.all
    property int bottom: root.all
}