// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/WorkspaceButton.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★

import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

Item {
    id: root

    required property var workspaceData
    required property int itemIndex
    property color accent: "#35d875"
    property color foreground: "#1e1e2e"

    readonly property bool focused: Hyprland.focusedWorkspace
        && Hyprland.focusedWorkspace.id === workspaceData.id

    implicitWidth: label.implicitWidth + 20
    implicitHeight: 26

    Rectangle {
        anchors.fill: parent
        anchors.margins: -1
        radius: 6
        color: "transparent"
        border.width: root.focused ? 1 : 0
        border.color: "#8035d875"
    }

    Rectangle {
        anchors.fill: parent
        radius: 5
        color: root.focused ? "#35d875" : root.palette[itemIndex % root.palette.length]
        opacity: root.focused ? 1 : 0.88
    }

    readonly property var palette: [
        "#f38ba8", "#fab387", "#f9e2af", "#a6e3a1",
        "#94e2d5", "#89dceb", "#89b4fa", "#cba6f7"
    ]

    Text {
        id: label
        anchors.centerIn: parent
        text: root.workspaceData.name
        color: root.foreground
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 13
        font.bold: root.focused
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: Hyprland.dispatch("workspace " + root.workspaceData.id)
    }

    scale: hoverArea.containsMouse ? 1.06 : 1
    Behavior on scale { NumberAnimation { duration: 110 } }

    MouseArea {
        id: hoverArea
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.NoButton
    }
}
