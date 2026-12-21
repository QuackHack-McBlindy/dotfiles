// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/AudioControl.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

Item {
    id: root
    scale: controlMouse.containsMouse ? 1.08 : 1.0
    Behavior on scale { NumberAnimation { duration: 110 } }
    property string device: "@DEFAULT_AUDIO_SINK@"
    property string icon: "󰕾"
    property string mutedIcon: "󰖁"
    property string tooltip: "Output volume"
    property color accent: "#a6e3a1"
    property color foreground: "#cdd6f4"
    property color mutedColor: "#f38ba8"
    property real level: 0.5
    property bool muted: false
    property string displayText: icon + " " + Math.round(level * 100) + "%"
    property bool hasReadInitialStatus: false
    property real previousLevel: -1
    property bool previousMuted: false
    function showOsd() {
        osdWindow.visible = true
        osdTimer.restart()
    }
    implicitWidth: label.implicitWidth + 14
    implicitHeight: 28

    Process {
        id: readStatus
        command: ["sh", "-lc", "wpctl get-volume " + root.device + " 2>/dev/null"]
        stdout: StdioCollector {
            onStreamFinished: {
                const match = text.match(/Volume:\s*([0-9.]+)/)
                const nextLevel = match ? Math.max(0, Math.min(1.5, Number(match[1]))) : root.level
                const nextMuted = text.indexOf("MUTED") >= 0
                const changed = root.hasReadInitialStatus && (Math.abs(nextLevel - root.previousLevel) > 0.005 || nextMuted !== root.previousMuted)
                root.level = nextLevel
                root.muted = nextMuted
                root.previousLevel = nextLevel
                root.previousMuted = nextMuted
                root.hasReadInitialStatus = true
                if (changed) root.showOsd()
            }
        }
    }

    Process {
        id: toggleMute
        command: ["wpctl", "set-mute", root.device, "toggle"]
        onExited: {
            readStatus.running = true
            root.showOsd()
        }
    }

    Timer {
        id: osdTimer
        interval: 1700
        repeat: false
        onTriggered: osdWindow.visible = false
    }

    Process {
        id: setLevel
        property real requested: root.level
        command: ["wpctl", "set-volume", root.device, Math.round(requested * 100) + "%"]
        onExited: {
            readStatus.running = true
            root.showOsd()
        }
    }

    Timer {
        interval: 250
        repeat: true
        running: true
        onTriggered: readStatus.running = true
    }

    Rectangle {
        anchors.fill: parent
        radius: 4
        color: controlMouse.containsMouse ? "#3a89b4fa" : "transparent"
        z: -1
        Behavior on color { ColorAnimation { duration: 110 } }
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: root.muted ? root.mutedIcon + " muted" : root.displayText
        color: controlMouse.containsMouse ? "#ffffff" : (root.muted ? root.mutedColor : root.accent)
        font.pixelSize: 12
        scale: 1.0
        Behavior on scale { NumberAnimation { duration: 110 } }
        Behavior on color { ColorAnimation { duration: 110 } }
    }

    MouseArea {
        id: controlMouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor
        onClicked: (mouse) => {
            if (mouse.button === Qt.LeftButton)
                toggleMute.running = true
            else
                volumePopup.open()
        }
    }

    // full-screen transparent layer keeps the OSD centered on the display.
    PanelWindow {
        id: osdWindow
        anchors { top: true; bottom: true; left: true; right: true }
        visible: false
        color: "transparent"
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "duckbar-audio-osd"
        WlrLayershell.exclusiveZone: -1

        Item {
            anchors.fill: parent
            Rectangle {
                anchors.centerIn: parent
                width: 620
                height: 230
                radius: 30
                color: "#f0242436"
                border.color: root.accent
                border.width: 4
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 34
                    spacing: 24
                    RowLayout {
                        Layout.fillWidth: true
                        Text {
                            text: root.muted ? root.mutedIcon : root.icon
                            color: root.muted ? root.mutedColor : root.accent
                            font.pixelSize: 64
                        }
                        Text {
                            text: root.tooltip
                            color: root.foreground
                            font.pixelSize: 34
                            font.bold: true
                            Layout.fillWidth: true
                        }
                        Text {
                            text: root.muted ? "MUTED" : Math.round(root.level * 100) + "%"
                            color: root.muted ? root.mutedColor : root.foreground
                            font.pixelSize: 42
                            font.bold: true
                        }
                    }
                    Rectangle {
                        Layout.fillWidth: true
                        height: 30
                        radius: 15
                        color: "#45455b"
                        clip: true
                        Rectangle {
                            width: parent.width * Math.max(0, Math.min(1, root.level / 1.5))
                            height: parent.height
                            radius: 15
                            color: root.muted ? root.mutedColor : root.accent
                            Behavior on width { NumberAnimation { duration: 100 } }
                        }
                    }
                }
            }
        }
    }

    Popup {
        id: volumePopup
        parent: root
        popupType: Popup.Window
        x: (root.width - width) / 2
        y: root.height + 6
        width: 190
        height: 66
        padding: 12
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
        onOpened: readStatus.running = true
        background: Rectangle {
            radius: 9
            color: "#242436"
            border.color: "#4935d875"
            border.width: 1
        }
        ColumnLayout {
            anchors.fill: parent
            spacing: 5
            Text {
                text: root.tooltip + " · " + Math.round(root.level * 100) + "%"
                color: root.foreground
                font.pixelSize: 11
                Layout.fillWidth: true
            }
            Slider {
                id: slider
                Layout.fillWidth: true
                from: 0
                to: 1.5
                stepSize: 0.01
                value: root.level
                onMoved: {
                    root.level = value
                    setLevel.requested = value
                    setLevel.running = true
                    root.showOsd()
                }
                onValueChanged: {
                    if (pressed) {
                        root.level = value
                        setLevel.requested = value
                        root.showOsd()
                    }
                }
            }
        }
    }
}
