// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/BrightnessControl.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Item {
    id: root
    scale: brightnessMouse.containsMouse ? 1.08 : 1.0
    Behavior on scale { NumberAnimation { duration: 110 } }
    property color foreground: "#cdd6f4"
    property color accent: "#f9e2af"
    property int level: 50
    property int maximum: 100
    property bool nightLightOn: false
    implicitWidth: label.implicitWidth + 14
    implicitHeight: 28

    Process {
        id: readBrightness
        command: ["sh", "-lc", "max=$(brightnessctl max 2>/dev/null); cur=$(brightnessctl get 2>/dev/null); [ -n \"$max\" ] && [ \"$max\" -gt 0 ] && echo $((cur * 100 / max))"]
        stdout: StdioCollector {
            onStreamFinished: {
                const value = Number(text.trim())
                if (Number.isFinite(value) && text.trim() !== "") root.level = Math.max(0, Math.min(100, value))
            }
        }
    }

    Process {
        id: setBrightness
        property int requested: root.level
        command: ["brightnessctl", "set", requested + "%"]
        onExited: readBrightness.running = true
    }

    Process {
        id: readNightLight
        command: ["sh", "-lc", "pgrep -x hyprsunset >/dev/null && echo ON || echo OFF"]
        stdout: StdioCollector {
            onStreamFinished: root.nightLightOn = text.trim() === "ON"
        }
    }

    Process {
        id: toggleNightLight
        command: ["sh", "-lc", "if pgrep -x hyprsunset >/dev/null; then pkill -x hyprsunset; else hyprsunset -t 4000 >/dev/null 2>&1 & fi"]
        onExited: readNightLight.running = true
    }

    Timer {
        interval: 5000
        repeat: true
        running: true
        onTriggered: {
            readBrightness.running = true
            readNightLight.running = true
        }
    }

    Component.onCompleted: readNightLight.running = true

    Rectangle {
        anchors.fill: parent
        radius: 4
        color: brightnessMouse.containsMouse ? "#3a89b4fa" : "transparent"
        z: -1
        Behavior on color { ColorAnimation { duration: 110 } }
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: "󰖔 " + (root.nightLightOn ? "ON" : "OFF")
        color: brightnessMouse.containsMouse ? "#ffffff" : root.accent
        font.pixelSize: 12
        scale: 1.0
        Behavior on scale { NumberAnimation { duration: 110 } }
        Behavior on color { ColorAnimation { duration: 110 } }
    }

    MouseArea {
        id: brightnessMouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor
        onClicked: mouse.button === Qt.LeftButton
            ? toggleNightLight.running = true
            : brightnessPopup.open()
    }

    Popup {
        id: brightnessPopup
        parent: root
        x: (root.width - width) / 2
        y: root.height + 6
        width: 190
        height: 66
        padding: 12
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
        background: Rectangle {
            radius: 9
            color: "#242436"
            border.color: "#49f9e2af"
        }
        ColumnLayout {
            anchors.fill: parent
            Text {
                text: "Brightness · " + root.level + "%"
                color: root.foreground
                font.pixelSize: 11
                Layout.fillWidth: true
            }
            Slider {
                Layout.fillWidth: true
                from: 1
                to: 100
                value: root.level
                onMoved: {
                    setBrightness.requested = Math.round(value)
                    setBrightness.running = true
                }
            }
        }
    }
}
