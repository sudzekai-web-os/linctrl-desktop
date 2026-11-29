pragma ComponentBehavior: Bound

import QtQuick
import "types"
import "elements"
import "../services"

QtObject {
    id: root

    property string source: {
        try {
            return JSON.parse(FileService.readAllText("appdata.json"))?.theme?.source ?? "themes/light.json";
        } catch (err) {
            return "themes/light.json";
        }
    }

    property var sourceJson: {
        try {
            return JSON.parse(FileService.readAllText(root.source)) ?? {};
        } catch (error) {
            return {};
        }
    }

    // METADATA

    property string name: sourceJson.name ?? ""
    property string description: sourceJson.description ?? ""

    // COLORS

    property color primaryColor: sourceJson.primaryColor ?? "#fe2201"
    property color dangerColor: sourceJson.dangerColor ?? "#dc3545"
    property color successColor: sourceJson.successColor ?? "#28a745"
    property color informationColor: sourceJson.informationColor ?? "#17a2b8"
    property color warningColor: sourceJson.warningColor ?? "#e0a52b"

    property color backgroundColor: sourceJson.backgroundColor ?? "#181818"
    property color surfaceColor: sourceJson.surfaceColor ?? "#1c1c1c"
    property color hoverColor: sourceJson.hoverColor ?? "#2e2e2e"
    property color activeColor: sourceJson.activeColor ?? "#383838"
    property color borderColor: sourceJson.borderColor ?? "#3d3d3d"

    property color foregroundColor: sourceJson.foregroundColor ?? "#ffffff"
    property color alternativeForegroundColor: sourceJson.alternativeForegroundColor ?? contrastColor(primaryColor)
    property color mutedColor: sourceJson.mutedColor ?? "#808080"
    property color disabledColor: sourceJson.disabledColor ?? "#555555"

    property color transparentColor: sourceJson.transparentColor ?? "transparent"

    // METRICS

    property string iconsFontFamily: sourceJson.iconsFontFamily ?? "bootstrap-icons"
    property string fontFamily: sourceJson.fontFamily ?? "Segoe UI"

    property int fontSize: sourceJson.fontSize ?? 16
    property int iconSize: sourceJson.iconSize ?? 22
    property int headingSize: sourceJson.headingSize ?? 26
    property int subheadingSize: sourceJson.subheadingSize ?? 20
    property int captionSize: sourceJson.captionSize ?? 12

    property int borderRadius: sourceJson.borderRadius ?? 10

    property real hoverLightness: sourceJson.hoverLightness ?? 1.2
    property real activeDarkness: sourceJson.activeDarkness ?? 1.2

    property real disabledOpacity: sourceJson.disabledOpacity ?? 0.1
    property color selectionColor: sourceJson.selectionColor ?? primaryColor
    property color selectedTextColor: sourceJson.selectedTextColor ?? contrastColor(selectionColor)
    property color placeholderColor: sourceJson.placeholderColor ?? mutedColor

    // Relative luminance gives a readable default for filled controls.
    function contrastColor(background: color): color {
        function linear(value) {
            return value <= 0.04045 ? value / 12.92 : Math.pow((value + 0.055) / 1.055, 2.4);
        }
        const luminance = 0.2126 * linear(background.r) + 0.7152 * linear(background.g) + 0.0722 * linear(background.b);
        return luminance > 0.179 ? "#000000" : "#ffffff";
    }

    property Padding zeroPadding: Padding {
        all: 0
    }
    property Padding buttonPadding: Padding {
        left: 12
        right: 12
        top: 8
        bottom: 8
    }
    property Padding iconPadding: Padding {
        all: 8
    }
    property Padding cardPadding: Padding {
        all: 12
    }
    property Padding inputPadding: Padding {
        all: 10
    }
    property Padding popupPadding: Padding {
        all: 8
    }

    property BorderStyle zeroBorder: BorderStyle {
        width: 0
        radius: 0
        color: root.transparentColor
    }
    property BorderStyle basicBorder: BorderStyle {
        width: 0
        radius: root.borderRadius
        color: root.transparentColor
    }
    property BorderStyle outlinedBorder: BorderStyle {
        width: 1
        radius: root.borderRadius
        color: root.borderColor
    }
    property BorderStyle focusedBorder: BorderStyle {
        width: 1
        radius: root.borderRadius
        color: root.primaryColor
    }

    component ThemeText: TextStyle {
        pixelSize: root.fontSize
        family: root.fontFamily
        color: root.foregroundColor
        weight: Font.Normal
    }

    component IconText: ThemeText {
        family: root.iconsFontFamily
        pixelSize: root.iconSize
    }

    // Shared state construction keeps every public style path unchanged.
    component ButtonFrame: FrameStyle {
        id: frame
        property color fill: root.transparentColor
        property bool filled: false
        property Padding insets: root.buttonPadding
        property BorderStyle outline: root.basicBorder
        property TextStyle normalText: root.text.muted
        property TextStyle hoverText: root.text.basic

        basic: StateStyle {
            color: frame.fill
            padding: frame.insets
            border: frame.outline
            text: frame.normalText
        }
        hover: StateStyle {
            color: frame.filled ? Qt.lighter(frame.fill, root.hoverLightness) : root.hoverColor
            padding: frame.insets
            border: frame.outline
            text: frame.hoverText
        }
        active: StateStyle {
            color: frame.filled ? Qt.darker(frame.fill, root.activeDarkness) : root.activeColor
            padding: frame.insets
            border: frame.outline
            text: frame.hoverText
        }
        disabled: StateStyle {
            color: Qt.alpha(frame.fill, root.disabledOpacity)
            padding: frame.insets
            border: frame.outline
            text: ThemeText {
                family: frame.normalText.family
                pixelSize: frame.normalText.pixelSize
                color: root.disabledColor
            }
        }
    }

    component FilledButton: ButtonFrame {
        id: filledFrame
        filled: true
        property color foreground: root.contrastColor(fill)
        normalText: ThemeText {
            color: filledFrame.foreground
        }
        hoverText: normalText
    }

    component CardState: StateStyle {
        id: cardState
        property color outlineColor: root.transparentColor
        property int outlineWidth: 0
        color: root.surfaceColor
        padding: root.cardPadding
        text: root.text.basic
        border: BorderStyle {
            width: cardState.outlineWidth
            radius: root.borderRadius
            color: cardState.outlineColor
        }
    }

    component FieldFrame: FrameStyle {
        id: field
        property color fill: root.backgroundColor
        property color accent: root.primaryColor
        property bool tinted: false
        property bool hoverFill: true
        property BorderStyle outline: root.outlinedBorder

        basic: StateStyle {
            color: field.fill
            padding: root.inputPadding
            border: field.outline
            text: root.text.basic
        }
        hover: StateStyle {
            color: field.tinted ? Qt.tint(field.fill, Qt.alpha(field.accent, 0.05)) : field.hoverFill ? root.hoverColor : field.fill
            padding: root.inputPadding
            border: BorderStyle {
                width: field.outline.width
                radius: field.outline.radius
                color: field.tinted ? field.accent : root.mutedColor
            }
            text: root.text.basic
        }
        active: StateStyle {
            color: field.tinted ? Qt.tint(field.fill, Qt.alpha(field.accent, 0.1)) : field.fill
            padding: root.inputPadding
            border: BorderStyle {
                width: 1
                radius: root.borderRadius
                color: field.accent
            }
            text: root.text.basic
        }
        disabled: StateStyle {
            color: root.surfaceColor
            padding: root.inputPadding
            border: root.outlinedBorder
            text: ThemeText {
                color: root.disabledColor
            }
        }
    }

    component AccentField: FieldFrame {
        id: accentField
        tinted: true
        outline: BorderStyle {
            width: 1
            radius: root.borderRadius
            color: accentField.accent
        }
    }

    property AppIconTextStyle iconText: AppIconTextStyle {
        basic: IconText {}
        heading: IconText {
            pixelSize: root.headingSize + 5
            weight: Font.Bold
        }
        subheading: IconText {
            pixelSize: root.subheadingSize + 5
            weight: Font.DemiBold
        }
        caption: IconText {
            pixelSize: root.captionSize + 5
            weight: Font.Normal
            color: root.mutedColor
        }
        primary: IconText {
            color: root.primaryColor
        }
        muted: IconText {
            color: root.mutedColor
        }
        danger: IconText {
            color: root.dangerColor
        }
        success: IconText {
            color: root.successColor
        }
        information: IconText {
            color: root.informationColor
        }
        warning: IconText {
            color: root.warningColor
        }
    }

    property AppTextStyle text: AppTextStyle {
        basic: ThemeText {}
        heading: ThemeText {
            pixelSize: root.headingSize
            weight: Font.Bold
        }
        subheading: ThemeText {
            pixelSize: root.subheadingSize
            weight: Font.DemiBold
        }
        caption: ThemeText {
            pixelSize: root.captionSize
            weight: Font.Normal
            color: root.mutedColor
        }
        primary: ThemeText {
            color: root.primaryColor
        }
        muted: ThemeText {
            color: root.mutedColor
        }
        danger: ThemeText {
            color: root.dangerColor
        }
        success: ThemeText {
            color: root.successColor
        }
        information: ThemeText {
            color: root.informationColor
        }
        warning: ThemeText {
            color: root.warningColor
        }
    }

    property AppButtonStyle button: AppButtonStyle {
        basic: ButtonFrame {}
        primary: FilledButton {
            fill: root.primaryColor
            foreground: root.alternativeForegroundColor
        }
        secondary: ButtonFrame {
            fill: root.surfaceColor
            outline: root.outlinedBorder
            normalText: root.text.basic
        }
        icon: ButtonFrame {
            insets: root.iconPadding
            normalText: root.iconText.muted
            hoverText: root.iconText.basic
        }
        danger: FilledButton {
            fill: root.dangerColor
        }
        success: FilledButton {
            fill: root.successColor
        }
        information: FilledButton {
            fill: root.informationColor
        }
        warning: FilledButton {
            fill: root.warningColor
        }
        muted: basic
    }

    property AppCardStyle card: AppCardStyle {
        basic: CardState {}
        secondary: CardState {
            color: root.backgroundColor
        }
        primary: CardState {
            outlineWidth: 1
            outlineColor: root.primaryColor
        }
        danger: CardState {
            outlineWidth: 1
            outlineColor: root.dangerColor
        }
        success: CardState {
            outlineWidth: 1
            outlineColor: root.successColor
        }
        information: CardState {
            outlineWidth: 1
            outlineColor: root.informationColor
        }
        warning: CardState {
            outlineWidth: 1
            outlineColor: root.warningColor
        }
        muted: secondary
    }

    property AppTextFieldStyle textInput: AppTextFieldStyle {
        basic: FieldFrame {}
        primary: AccentField {
            accent: root.primaryColor
        }
        secondary: FieldFrame {
            fill: root.surfaceColor
            outline: root.basicBorder
        }
        danger: AccentField {
            accent: root.dangerColor
        }
        success: AccentField {
            accent: root.successColor
        }
        information: AccentField {
            accent: root.informationColor
        }
        muted: basic
        warning: basic
    }

    property AppComboBoxStyle comboBox: AppComboBoxStyle {
        basic: FieldFrame {
            hoverFill: false
        }
        primary: basic
        secondary: basic
        danger: AccentField {
            accent: root.dangerColor
        }
        success: AccentField {
            accent: root.successColor
        }
        information: basic
        muted: basic
        warning: basic
    }

    property AppPopupStyle popup: AppPopupStyle {
        basic: StateStyle {
            color: root.surfaceColor
            padding: root.popupPadding
            border: root.outlinedBorder
            text: root.text.basic
        }
        primary: basic
        secondary: basic
        muted: basic
        danger: basic
        success: basic
        information: basic
        warning: basic
    }
}
