pragma Singleton

import QtQuick

QtObject {
    function load() {
        return JSON.parse(FileService.readAllText("appdata.json"));
    }

    function update(appData) {
        FileService.writeAllText("appdata.json", JSON.stringify(appData));
        MainLayoutPagesService.updatePages()
    }
}
