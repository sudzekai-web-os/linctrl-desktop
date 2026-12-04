pragma Singleton

import QtQuick

QtObject {
    id: root

    property Theme currentTheme: Theme {}

    function cloneStyle(source) {
        if (source === null || source === undefined)
            return source;

        if (typeof source !== "object")
            return source;

        let result = {};

        for (let key in source) {
            if (key === "objectName" || typeof source[key] === "function")
                continue;

            if (key === "color") {
                result[key] = source[key];
                continue;
            }

            result[key] = cloneStyle(source[key]);
        }

        return result;
    }
}
