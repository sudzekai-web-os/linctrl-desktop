import QtQuick
import Application

Image {
    source: FileService.getFileUrl(DirectoryService.applicationPath + "/Qml/Pages/Options/favicon.v2.svg")

    width: 64
    height: 64

    sourceSize.width: width
    sourceSize.height: height

    fillMode: Image.PreserveAspectFit
    smooth: true
}