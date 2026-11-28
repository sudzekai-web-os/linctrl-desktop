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
            console.warn("Failed to load theme:", error);
            return {};
        }
    }

    // ==================================================
    // METADATA
    // ==================================================

    property string name: sourceJson.name ?? ""
    property string description: sourceJson.description ?? ""

    // ==================================================
    // COLORS
    // ==================================================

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
    property color mutedColor: sourceJson.mutedColor ?? "#808080"
    property color disabledColor: sourceJson.disabledColor ?? "#555555"

    property color transparentColor: sourceJson.transparentColor ?? "transparent"

    // ==================================================
    // METRICS
    // ==================================================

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

    // ==================================================
    // COMMON PADDING
    // ==================================================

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

    // ==================================================
    // COMMON BORDERS
    // ==================================================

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

    // ==================================================
    // TEXT
    // ==================================================

    property AppTextStyle text: AppTextStyle {

        basic: TextStyle {
            pixelSize: root.fontSize
            family: root.fontFamily
            color: root.foregroundColor
            weight: Font.Normal
        }

        icon: TextStyle {
            pixelSize: root.iconSize
            family: root.iconsFontFamily
            color: root.foregroundColor
            weight: Font.Normal
        }

        heading: TextStyle {
            pixelSize: root.headingSize
            family: root.fontFamily
            color: root.foregroundColor
            weight: Font.Bold
        }

        subheading: TextStyle {
            pixelSize: root.subheadingSize
            family: root.fontFamily
            color: root.foregroundColor
            weight: Font.DemiBold
        }

        caption: TextStyle {
            pixelSize: root.captionSize
            family: root.fontFamily
            color: root.mutedColor
            weight: Font.Normal
        }

        primary: TextStyle {
            pixelSize: root.fontSize
            family: root.fontFamily
            color: root.primaryColor
            weight: Font.Normal
        }

        muted: TextStyle {
            pixelSize: root.fontSize
            family: root.fontFamily
            color: root.mutedColor
            weight: Font.Normal
        }

        danger: TextStyle {
            pixelSize: root.fontSize
            family: root.fontFamily
            color: root.dangerColor
            weight: Font.Normal
        }

        success: TextStyle {
            pixelSize: root.fontSize
            family: root.fontFamily
            color: root.successColor
            weight: Font.Normal
        }

        information: TextStyle {
            pixelSize: root.fontSize
            family: root.fontFamily
            color: root.informationColor
            weight: Font.Normal
        }

        warning: TextStyle {
            pixelSize: root.fontSize
            family: root.fontFamily
            color: root.warningColor
            weight: Font.Normal
        }
    }

    // ==================================================
    // BUTTONS
    // ==================================================

    property AppButtonStyle button: AppButtonStyle {

        // Basic

        basic: FrameStyle {
            id: basicButton

            basic: StateStyle {
                color: root.transparentColor
                padding: root.buttonPadding
                border: root.basicBorder
                text: root.text.muted
            }

            hover: StateStyle {
                color: root.hoverColor
                padding: basicButton.basic.padding
                border: basicButton.basic.border
                text: root.text.basic
            }

            active: StateStyle {
                color: root.activeColor
                padding: basicButton.basic.padding
                border: basicButton.basic.border
                text: root.text.basic
            }

            disabled: StateStyle {
                color: root.transparentColor
                padding: basicButton.basic.padding
                border: basicButton.basic.border

                text: TextStyle {
                    family: root.fontFamily
                    pixelSize: root.fontSize
                    color: root.disabledColor
                    weight: Font.Normal
                }
            }
        }

        // Primary

        primary: FrameStyle {
            id: primaryButton

            basic: StateStyle {
                color: root.primaryColor
                padding: root.buttonPadding
                border: root.basicBorder
                text: root.text.basic
            }

            hover: StateStyle {
                color: Qt.lighter(primaryButton.basic.color, root.hoverLightness)
                padding: primaryButton.basic.padding
                border: primaryButton.basic.border
                text: primaryButton.basic.text
            }

            active: StateStyle {
                color: Qt.darker(primaryButton.basic.color, root.activeDarkness)
                padding: primaryButton.basic.padding
                border: primaryButton.basic.border
                text: primaryButton.basic.text
            }

            disabled: StateStyle {
                color: root.surfaceColor
                padding: primaryButton.basic.padding
                border: primaryButton.basic.border
                text: root.text.muted
            }
        }

        // Secondary

        secondary: FrameStyle {
            id: secondaryButton

            basic: StateStyle {
                color: root.surfaceColor
                padding: root.buttonPadding
                border: root.outlinedBorder
                text: root.text.basic
            }

            hover: StateStyle {
                color: root.hoverColor
                padding: secondaryButton.basic.padding
                border: secondaryButton.basic.border
                text: secondaryButton.basic.text
            }

            active: StateStyle {
                color: root.activeColor
                padding: secondaryButton.basic.padding
                border: secondaryButton.basic.border
                text: secondaryButton.basic.text
            }

            disabled: basicButton.disabled
        }

        // Icon

        icon: FrameStyle {
            id: iconButton

            basic: StateStyle {
                color: root.transparentColor
                padding: root.iconPadding
                border: root.basicBorder

                text: TextStyle {
                    family: root.iconsFontFamily
                    pixelSize: root.iconSize
                    color: root.mutedColor
                    weight: Font.Normal
                }
            }

            hover: StateStyle {
                color: root.hoverColor
                padding: iconButton.basic.padding
                border: iconButton.basic.border
                text: root.text.icon
            }

            active: StateStyle {
                color: root.activeColor
                padding: iconButton.basic.padding
                border: iconButton.basic.border
                text: root.text.icon
            }

            disabled: StateStyle {
                color: root.transparentColor
                padding: iconButton.basic.padding
                border: iconButton.basic.border

                text: TextStyle {
                    family: root.iconsFontFamily
                    pixelSize: root.iconSize
                    color: root.disabledColor
                    weight: Font.Normal
                }
            }
        }

        // Danger

        danger: FrameStyle {
            id: dangerButton

            basic: StateStyle {
                color: root.dangerColor
                padding: root.buttonPadding
                border: root.basicBorder
                text: root.text.basic
            }

            hover: StateStyle {
                color: Qt.lighter(dangerButton.basic.color, root.hoverLightness)
                padding: dangerButton.basic.padding
                border: dangerButton.basic.border
                text: dangerButton.basic.text
            }

            active: StateStyle {
                color: Qt.darker(dangerButton.basic.color, root.activeDarkness)
                padding: dangerButton.basic.padding
                border: dangerButton.basic.border
                text: dangerButton.basic.text
            }

            disabled: primaryButton.disabled
        }

        // Success

        success: FrameStyle {
            id: successButton

            basic: StateStyle {
                color: root.successColor
                padding: root.buttonPadding
                border: root.basicBorder
                text: root.text.basic
            }

            hover: StateStyle {
                color: Qt.lighter(successButton.basic.color, root.hoverLightness)
                padding: successButton.basic.padding
                border: successButton.basic.border
                text: successButton.basic.text
            }

            active: StateStyle {
                color: Qt.darker(successButton.basic.color, root.activeDarkness)
                padding: successButton.basic.padding
                border: successButton.basic.border
                text: successButton.basic.text
            }

            disabled: primaryButton.disabled
        }

        // Information

        information: FrameStyle {
            id: informationButton

            basic: StateStyle {
                color: root.informationColor
                padding: root.buttonPadding
                border: root.basicBorder
                text: root.text.basic
            }

            hover: StateStyle {
                color: Qt.lighter(informationButton.basic.color, root.hoverLightness)
                padding: informationButton.basic.padding
                border: informationButton.basic.border
                text: informationButton.basic.text
            }

            active: StateStyle {
                color: Qt.darker(informationButton.basic.color, root.activeDarkness)
                padding: informationButton.basic.padding
                border: informationButton.basic.border
                text: informationButton.basic.text
            }

            disabled: primaryButton.disabled
        }

        // Warning

        warning: FrameStyle {
            id: warningButton

            basic: StateStyle {
                color: root.warningColor
                padding: root.buttonPadding
                border: root.basicBorder
                text: root.text.basic
            }

            hover: StateStyle {
                color: Qt.lighter(warningButton.basic.color, root.hoverLightness)
                padding: warningButton.basic.padding
                border: warningButton.basic.border
                text: warningButton.basic.text
            }

            active: StateStyle {
                color: Qt.darker(warningButton.basic.color, root.activeDarkness)
                padding: warningButton.basic.padding
                border: warningButton.basic.border
                text: warningButton.basic.text
            }

            disabled: primaryButton.disabled
        }

        muted: basic
    }

    // ==================================================
    // CARDS
    // ==================================================

    property AppCardStyle card: AppCardStyle {

        basic: StateStyle {
            color: root.surfaceColor
            padding: root.cardPadding
            border: root.basicBorder
            text: root.text.basic
        }

        secondary: StateStyle {
            color: root.backgroundColor
            padding: root.cardPadding
            border: root.basicBorder
            text: root.text.basic
        }

        primary: StateStyle {
            color: root.surfaceColor
            padding: root.cardPadding
            text: root.text.basic

            border: BorderStyle {
                width: 1
                radius: root.borderRadius
                color: root.primaryColor
            }
        }

        danger: StateStyle {
            color: root.surfaceColor
            padding: root.cardPadding
            text: root.text.basic

            border: BorderStyle {
                width: 1
                radius: root.borderRadius
                color: root.dangerColor
            }
        }

        success: StateStyle {
            color: root.surfaceColor
            padding: root.cardPadding
            text: root.text.basic

            border: BorderStyle {
                width: 1
                radius: root.borderRadius
                color: root.successColor
            }
        }

        information: StateStyle {
            color: root.surfaceColor
            padding: root.cardPadding
            text: root.text.basic

            border: BorderStyle {
                width: 1
                radius: root.borderRadius
                color: root.informationColor
            }
        }

        warning: StateStyle {
            color: root.surfaceColor
            padding: root.cardPadding
            text: root.text.basic

            border: BorderStyle {
                width: 1
                radius: root.borderRadius
                color: root.warningColor
            }
        }

        muted: secondary
    }

    // ==================================================
    // TEXT INPUTS
    // ==================================================

    property AppTextFieldStyle textInput: AppTextFieldStyle {

        basic: FrameStyle {
            id: basicInput

            basic: StateStyle {
                color: root.backgroundColor
                padding: root.inputPadding
                border: root.outlinedBorder
                text: root.text.basic
            }

            hover: StateStyle {
                color: basicInput.basic.color
                padding: basicInput.basic.padding
                text: basicInput.basic.text

                border: BorderStyle {
                    width: 1
                    radius: root.borderRadius
                    color: root.mutedColor
                }
            }

            active: StateStyle {
                color: basicInput.basic.color
                padding: basicInput.basic.padding
                text: basicInput.basic.text
                border: root.focusedBorder
            }

            disabled: StateStyle {
                color: root.surfaceColor
                padding: basicInput.basic.padding
                border: basicInput.basic.border
                text: root.text.muted
            }
        }

        danger: FrameStyle {
            basic: StateStyle {
                color: root.backgroundColor
                padding: root.inputPadding
                text: root.text.basic

                border: BorderStyle {
                    width: 1
                    radius: root.borderRadius
                    color: root.dangerColor
                }
            }

            hover: basic
            active: basic
            disabled: basicInput.disabled
        }

        success: FrameStyle {
            basic: StateStyle {
                color: root.backgroundColor
                padding: root.inputPadding
                text: root.text.basic

                border: BorderStyle {
                    width: 1
                    radius: root.borderRadius
                    color: root.successColor
                }
            }

            hover: basic
            active: basic
            disabled: basicInput.disabled
        }

        primary: basic
        secondary: basic
        muted: basic
        information: basic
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
