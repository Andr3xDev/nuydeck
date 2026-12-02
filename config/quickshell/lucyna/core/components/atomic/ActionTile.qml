import QtQuick
import "../../theme" as Theme
import "../../animations" as Animations

// Presentation-only square tile for ActionTiles; all state lives in the host.
Rectangle {
    id: root

    property string glyph: ""
    property bool fired: false
    property bool selected: false
    property string hostLayer: "surface"

    signal clicked()

    readonly property int side: Theme.Tokens.comp.actionTile.side

    implicitWidth: side
    implicitHeight: side
    radius: Theme.Tokens.radius.lg
    // Transparent in the hover hue so the color animation does not pass through black.
    color: fired ? Theme.Tokens.color.accentSurface
         : area.containsMouse ? Theme.Tokens.hoverFor(hostLayer)
         : Qt.alpha(Theme.Tokens.hoverFor(hostLayer), 0)
    border.width: (fired || selected) ? Theme.Tokens.border.md : Theme.Tokens.border.sm
    border.color: (fired || selected) ? Theme.Tokens.color.accent : Theme.Tokens.color.border

    Behavior on color {
        Animations.MotionColorAnimation { role: "stateFast" }
    }
    Behavior on border.color {
        Animations.MotionColorAnimation { role: "stateFast" }
    }

    QsText {
        anchors.centerIn: parent
        text: root.glyph
        role: "icon"
        iconSize: "xxl"
        color: root.fired ? Theme.Tokens.color.accent : Theme.Tokens.color.textPrimary
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
