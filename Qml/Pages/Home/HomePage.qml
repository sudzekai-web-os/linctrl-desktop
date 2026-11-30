import QtQuick
import QtQuick.Layouts

import QML.Elements
import "."

AppContent {
    AppHeading {
        Layout.fillWidth: true
        text: "LinCtrl"
    }

    AppCard {
        Layout.topMargin: 10
        Layout.fillWidth: true

        contentItem: ColumnLayout {
            ServersListSection {
                Layout.fillWidth: true
            }
        }
    }

    Item {
        Layout.fillHeight: true
    }
}
