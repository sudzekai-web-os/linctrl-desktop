import QtQuick
import QtQuick.Window
import QtQuick.Controls.Basic
import "."
import "../styles"

Popup {
    id: root
    property var elementStyle: Styles.currentTheme.popup.basic
    property alias borderWidth: backgroundRectangle.border.width
    property alias borderColor: backgroundRectangle.border.color

    function popup(anchorItem, positionX, positionY) {
        const anchor = anchorItem || root.parent;
        if (!anchor)
            return;
        const window = anchor.Window.window;
        if (window)
            root.parent = window.contentItem;
        const position = anchor.mapToItem(root.parent, positionX ?? 0, positionY ?? anchor.height);
        root.x = Math.max(0, Math.min(position.x, root.parent.width - root.width));
        root.y = Math.max(0, Math.min(position.y, root.parent.height - root.height));
        open();
    }


    // A nonnegative common padding takes precedence over style sides.
    padding: elementStyle.padding?.all ?? -1

    leftPadding: root.padding >= 0 ? root.padding : (elementStyle.padding?.left ?? 0)
    rightPadding: root.padding >= 0 ? root.padding : (elementStyle.padding?.right ?? 0)
    topPadding: root.padding >= 0 ? root.padding : (elementStyle.padding?.top ?? 0)
    bottomPadding: root.padding >= 0 ? root.padding : (elementStyle.padding?.bottom ?? 0)

    // Keep common padding authoritative, even over explicitly assigned sides.
    Binding {
        when: root.padding >= 0
        restoreMode: Binding.RestoreBindingOrValue
        root.leftPadding: root.padding
        root.rightPadding: root.padding
        root.topPadding: root.padding
        root.bottomPadding: root.padding
    }

    background: Rectangle {
        id: backgroundRectangle
        color: root.elementStyle.color
        radius: root.elementStyle.border.radius
        border.width: root.elementStyle.border.width
        border.color: root.elementStyle.border.color
    }
}
