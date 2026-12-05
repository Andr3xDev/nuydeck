pragma Singleton

import QtQuick

QtObject {
    id: palette

    readonly property string id:   "nadir"
    readonly property string name: "Nuytek Nadir"

    readonly property QtObject neutral: QtObject {
        readonly property color bg:             "#121212"
        readonly property color surface:        "#181818"
        readonly property color surfaceRaised:  "#1E1E1E"
        readonly property color border:         "#2F2F2F"
        readonly property color borderMuted:    "#282828"
        readonly property color borderStrong:   "#393939"
        readonly property color borderField:    "#575757"
        readonly property color borderControl:  "#7F7F7F"
        readonly property color focusField:     "#087572"
        readonly property color fieldFill:      "#121212"
        readonly property color surfaceHover:   "#222222"
        readonly property color surfacePressed: "#292929"
        readonly property color raisedHover:    "#252525"
        readonly property color raisedPressed:  "#2B2B2B"
        readonly property color selectedFill:      "#022D2C"
        readonly property color selectedFillHover: "#083332"
        readonly property color textMuted:      "#8A9F98"
        readonly property color textSecondary:  "#ADBEB8"
        readonly property color textPrimary:    "#E7EFEC"
        readonly property color onAccent:       "#121212"
        // QML reads hex as #AARRGGBB, so the DS #0000008C is written #8C000000.
        readonly property color scrim:          "#8C000000"
    }

    readonly property QtObject hue: QtObject {
        readonly property QtObject turquoise:  QtObject { readonly property color fill: "#5AE2DD"; readonly property color surface: "#004845" }
        readonly property QtObject aquamarine: QtObject { readonly property color fill: "#65CBA0"; readonly property color surface: "#0D3C2A" }
        readonly property QtObject blue:       QtObject { readonly property color fill: "#9BCAE6"; readonly property color surface: "#194056" }
        readonly property QtObject red:        QtObject { readonly property color fill: "#FF7C82"; readonly property color surface: "#572F30" }
        readonly property QtObject green:      QtObject { readonly property color fill: "#90D36E"; readonly property color surface: "#2E4323" }
        readonly property QtObject orange:     QtObject { readonly property color fill: "#E7942A"; readonly property color surface: "#503617" }
    }
}
