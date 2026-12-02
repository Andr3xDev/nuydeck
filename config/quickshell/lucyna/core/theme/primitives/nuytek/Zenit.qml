pragma Singleton

import QtQuick

/*!
    Zenit — nuytek design system
*/
QtObject {
    id: palette

    readonly property string id:   "zenit"
    readonly property string name: "Nuytek Zenit"

    readonly property QtObject neutral: QtObject {
        readonly property color bg:             "#EFEFEF"
        readonly property color surface:        "#F7F7F7"
        readonly property color surfaceRaised:  "#FFFFFF"
        readonly property color border:         "#C8C8C8"
        readonly property color borderMuted:    "#D1D1D1"
        readonly property color borderStrong:   "#B8B8B8"
        readonly property color borderControl:  "#7C7C7C"
        readonly property color bgHover:        "#E8E8E8"
        readonly property color bgPressed:      "#E2E2E2"
        readonly property color surfaceHover:   "#EBEBEB"
        readonly property color surfacePressed: "#E4E4E4"
        readonly property color raisedHover:    "#F3F3F3"
        readonly property color raisedPressed:  "#ECECEC"
        readonly property color selectedFill:      "#E2E2E2"
        readonly property color selectedFillHover: "#DBDBDB"
        readonly property color textMuted:      "#556761"
        readonly property color textSecondary:  "#2F3B37"
        readonly property color textPrimary:    "#14211D"
        readonly property color onAccent:       "#F7F7F7"
    }

    readonly property QtObject hue: QtObject {
        readonly property QtObject turquoise:  QtObject { readonly property color fill: "#006561"; readonly property color surface: "#A3E6E2" }
        readonly property QtObject aquamarine: QtObject { readonly property color fill: "#15563C"; readonly property color surface: "#AFE6CB" }
        readonly property QtObject blue:       QtObject { readonly property color fill: "#2F5C74"; readonly property color surface: "#C2DBEB" }
        readonly property QtObject red:        QtObject { readonly property color fill: "#A82B3B"; readonly property color surface: "#FDC8C8" }
        readonly property QtObject green:      QtObject { readonly property color fill: "#15563C"; readonly property color surface: "#AFE6CB" }
        readonly property QtObject orange:     QtObject { readonly property color fill: "#854F01"; readonly property color surface: "#EED2B7" }
    }
}
