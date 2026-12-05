pragma Singleton

import QtQuick

QtObject {
    id: palette

    readonly property string id:   "zenit"
    readonly property string name: "Nuytek Zenit"

    readonly property QtObject neutral: QtObject {
        readonly property color bg:             "#EFEFEF"
        readonly property color surface:        "#F7F7F7"
        readonly property color surfaceRaised:  "#FFFFFF"
        readonly property color border:         "#DBDBDB"
        readonly property color borderMuted:    "#E3E3E3"
        readonly property color borderStrong:   "#CFCFCF"
        readonly property color borderField:    "#9F9F9F"
        readonly property color borderControl:  "#7A7A7A"
        readonly property color focusField:     "#009591"
        readonly property color fieldFill:      "#FFFFFF"
        readonly property color surfaceHover:   "#EBEBEB"
        readonly property color surfacePressed: "#E4E4E4"
        readonly property color raisedHover:    "#F3F3F3"
        readonly property color raisedPressed:  "#ECECEC"
        readonly property color selectedFill:      "#D8EFEE"
        readonly property color selectedFillHover: "#CEE5E4"
        readonly property color textMuted:      "#50625C"
        readonly property color textSecondary:  "#2F3B37"
        readonly property color textPrimary:    "#14211D"
        readonly property color onAccent:       "#F7F7F7"
        // QML reads hex as #AARRGGBB, so the DS #12121252 is written #52121212.
        readonly property color scrim:          "#52121212"
    }

    readonly property QtObject hue: QtObject {
        readonly property QtObject turquoise:  QtObject { readonly property color fill: "#006561"; readonly property color surface: "#9FE7E3" }
        readonly property QtObject aquamarine: QtObject { readonly property color fill: "#15563C"; readonly property color surface: "#AFD7C3" }
        readonly property QtObject blue:       QtObject { readonly property color fill: "#2F5C74"; readonly property color surface: "#B9DDF4" }
        readonly property QtObject red:        QtObject { readonly property color fill: "#A82B3B"; readonly property color surface: "#FDC8C8" }
        readonly property QtObject green:      QtObject { readonly property color fill: "#3B6920"; readonly property color surface: "#C4E2B6" }
        readonly property QtObject orange:     QtObject { readonly property color fill: "#854F01"; readonly property color surface: "#EED3B7" }
    }
}
