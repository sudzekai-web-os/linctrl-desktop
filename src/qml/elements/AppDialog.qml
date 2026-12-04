import QtQuick
import QtQuick.Window
import QtQuick.Layouts
import QtQuick.Controls.Basic
import "../styles"

Window {
    id: root

    property bool busy: false

    property alias topAreaContent: topArea.data
    property alias bottomAreaContent: bottomArea.data
    default property alias dialogContent: container.data

    readonly property bool hasTopArea: topArea.children.length > 0
    readonly property bool hasBottomArea: bottomArea.children.length > 0

    flags: Qt.Dialog | Qt.WindowTitleHint | Qt.WindowSystemMenuHint | Qt.WindowCloseButtonHint
    modality: Qt.WindowModal
    visible: false
    minimumWidth: 360
    minimumHeight: 180
    width: 480
    height: Math.min(600, Math.max(minimumHeight, layout.implicitHeight + 32))
    color: Styles.currentTheme.card.secondary.color

    onClosing: close => {
        if (root.busy)
            close.accepted = false;
    }

    function open() {
        if (transientParent) {
            x = transientParent.x + (transientParent.width - width) / 2;
            y = transientParent.y + (transientParent.height - height) / 2;
        }
        show();
        raise();
        requestActivate();
    }

    property Item frame: Item {
        parent: root.contentItem
        anchors.fill: parent

        Shortcut {
            sequence: "Escape"
            enabled: root.visible
            context: Qt.WindowShortcut
            onActivated: root.close()
        }

        ColumnLayout {
            id: layout
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            AppHeading {
                Layout.fillWidth: true
                visible: root.title.length > 0
                text: root.title
                textFormat: Text.PlainText
                wrapMode: Text.Wrap
            }

            ColumnLayout {
                id: topArea
                visible: root.hasTopArea
                Layout.fillWidth: true
            }

            ScrollView {
                id: scroll
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredHeight: container.implicitHeight
                clip: true
                contentWidth: availableWidth
                contentHeight: container.implicitHeight
                ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                ColumnLayout {
                    id: container
                    width: scroll.availableWidth
                    spacing: 10
                }
            }

            ColumnLayout {
                id: bottomArea
                visible: root.hasBottomArea
                Layout.fillWidth: true
            }
        }
    }
}
