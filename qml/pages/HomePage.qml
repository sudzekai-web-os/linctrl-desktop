import QtQuick
import QtQuick.Layouts

import "../elements"
import "home"

AppContent {
    text: "LinCtrl"

    AppCard {
        Layout.topMargin: 10
        Layout.fillWidth: true

        contentItem: ColumnLayout {
            ServersListSection {
                Layout.fillWidth: true
            }
        }
    }
}
