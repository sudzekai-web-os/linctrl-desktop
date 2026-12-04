import QtQuick
import QtQuick.Layouts

import "../../elements"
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
