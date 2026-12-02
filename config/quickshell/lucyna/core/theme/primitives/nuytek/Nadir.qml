pragma Singleton

import QtQuick

/*!
    Nadir — nuytek design system
*/
QtObject {
    id: palette

    readonly property string id:   "nadir"
    readonly property string name: "Nuytek Nadir"

    readonly property QtObject neutral: QtObject {
        readonly property color bg:             "#121212"
        readonly property color surface:        "#181818"
        readonly property color border:         "#393939"
        readonly property color borderMuted:    "#313131"
        readonly property color borderStrong:   "#484848"
        readonly property color textMuted:      "#869B94"
        readonly property color textSecondary:  "#ADBEB8"
        readonly property color textPrimary:    "#E7EFEC"
        readonly property color onAccent:       "#121212"
    }

    readonly property QtObject hue: QtObject {
        readonly property QtObject turquoise:  QtObject { readonly property color fill: "#5AE2DD"; readonly property color surface: "#003C3A" }
        readonly property QtObject aquamarine: QtObject { readonly property color fill: "#65CBA0"; readonly property color surface: "#023D29" }
        readonly property QtObject blue:       QtObject { readonly property color fill: "#9BCAE6"; readonly property color surface: "#223642" }
        readonly property QtObject red:        QtObject { readonly property color fill: "#FA777E"; readonly property color surface: "#4D2527" }
        readonly property QtObject green:      QtObject { readonly property color fill: "#65CBA0"; readonly property color surface: "#023D29" }
        readonly property QtObject orange:     QtObject { readonly property color fill: "#E18E22"; readonly property color surface: "#432E17" }
    }
}
