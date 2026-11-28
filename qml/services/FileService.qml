pragma Singleton

import QtQuick

import linctrl_desktop

QtObject {
    readonly property var writeAllText: function (fileName, text) {
        File.writeAllText(fileName, text)
    }
    readonly property var readAllText: function(fileName) {
        return File.readAllText(fileName)
    }
}
