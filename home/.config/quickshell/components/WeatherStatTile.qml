// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/WeatherStatTile.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★

import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    property string icon: ""
    property string title: ""
    property string value: ""
    property color tint: "#89dceb"

    Layout.fillWidth: true
    Layout.preferredHeight: 48
    radius: 10
    color: "#4d313244"

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 9
        anchors.rightMargin: 8
        spacing: 8

        Text {
            text: root.icon
            color: root.tint
            font.pixelSize: 18
            font.family: "JetBrainsMono Nerd Font"
        }

        ColumnLayout {
            spacing: 1

            Text {
                text: root.title
                color: "#7f849c"
                font.pixelSize: 10
                font.family: "sans-serif"
            }

            Text {
                text: root.value
                color: "#cdd6f4"
                font.pixelSize: 13
                font.bold: true
                font.family: "sans-serif"
            }
        }
    }

}
