pragma Singleton

import QtQuick

import linctrl_desktop

QtObject {
    function writeAllText(fileName, text) {
        File.writeAllText(fileName, text);
    }
    function readAllText(fileName) {
        return File.readAllText(fileName);
    }
    function getFileUrl(fileName) {
        return File.getFileUrl(fileName);
    }
}
