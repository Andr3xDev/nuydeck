import QtQuick
import QtQuick.Controls
import "../../theme" as Theme

/*!
    QsComboBox — drop-in replacement for ComboBox with shell visual style.
*/
ComboBox {
    id: root

    property int maxPopupHeight: 200

    implicitHeight: 32

    background: Rectangle {
        color:        Theme.Tokens.color.fieldFill
        radius:       Theme.Tokens.radius.sm
        border.width: root.activeFocus ? Theme.Tokens.border.md : Theme.Tokens.border.sm
        border.color: root.activeFocus ? Theme.Tokens.color.focusField
                    : root.hovered ? Theme.Tokens.color.borderControl
                    : Theme.Tokens.color.borderField
    }

    contentItem: QsText {
        leftPadding:       8
        text:              root.displayText
        role:              "subtitle"
        verticalAlignment: Text.AlignVCenter
        elide:             Text.ElideRight
    }

    delegate: ItemDelegate {
        width:       root.width
        highlighted: root.highlightedIndex === index
        readonly property bool chosen: root.currentIndex === index

        contentItem: QsText {
            leftPadding:       8
            text:              modelData
            role:              "subtitle"
            color:             chosen
                                   ? Theme.Tokens.color.selectedText
                                   : Theme.Tokens.color.textPrimary
            verticalAlignment: Text.AlignVCenter
        }
        background: Rectangle {
            color:  chosen
                        ? (highlighted ? Theme.Tokens.color.selectedFillHover : Theme.Tokens.color.selectedFill)
                        : (highlighted ? Theme.Tokens.color.raisedHover : "transparent")
            radius: Theme.Tokens.radius.md
        }
    }

    popup: Popup {
        y:       root.height + 2
        width:   root.width
        padding: 0

        background: Rectangle {
            color:        Theme.Tokens.color.surfaceRaised
            radius:       Theme.Tokens.radius.md
            border.width: 1
            border.color: Theme.Tokens.color.border
        }

        contentItem: Rectangle {
            color:  "transparent"
            radius: Theme.Tokens.radius.lg
            clip:   true

            implicitHeight: Math.min(_list.contentHeight + Theme.Tokens.space.sm * 2,
                                     root.maxPopupHeight)

            ListView {
                id: _list
                anchors {
                    fill:         parent
                    topMargin:    Theme.Tokens.space.xs
                    bottomMargin: Theme.Tokens.space.xs
                    leftMargin:   Theme.Tokens.space.xs
                    rightMargin:  Theme.Tokens.space.xs
                }
                clip:         true
                model:        root.delegateModel
                currentIndex: root.highlightedIndex
                ScrollIndicator.vertical: ScrollIndicator { }
            }
        }
    }
}
