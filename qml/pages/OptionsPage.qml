pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import "options"
import "../elements"

AppContent {
    text: "Настройки"

    AppCard {
        Layout.topMargin: 10
        Layout.fillWidth: true

        contentItem: ColumnLayout {
            ThemesSection {
                Layout.fillWidth: true
            }
        }
    }
}