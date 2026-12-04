pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import "."
import "../../elements"

AppContent {
    AppHeading {
        Layout.fillWidth: true
        text: "Настройки"
    }

    AppCard {
        Layout.topMargin: 10
        Layout.fillWidth: true

        contentItem: ColumnLayout {
            ThemesSection {
                Layout.fillWidth: true
            }
        }
    }

    Item {
        Layout.fillHeight: true
    }
}
