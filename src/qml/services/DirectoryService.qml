pragma Singleton

import QtQuick

import linctrl_desktop

QtObject {
    readonly property var getFiles: function (directoryName) {
        return Directory.getFiles(directoryName)
    }
    readonly property var getDirectories: function(directoryName) {
        return Directory.getDirectories(directoryName)
    }
}
