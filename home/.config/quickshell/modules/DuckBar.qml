// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/modules/DuckBar.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Io
import "../components"

ShellRoot {
    id: shell

    WorkspaceOverview {
        id: workspaceOverview
        backgroundColor: shell.bg
        panelColor: shell.surface
        textColor: shell.fg
        mutedColor: shell.muted
        accentColor: shell.green
    }

    // Catppuccin Mocha + duck-green accents
    readonly property color bg: "#1e1e2e"
    readonly property color fg: "#cdd6f4"
    readonly property color green: "#35d875"
    readonly property color muted: "#6c7086"
    readonly property color blue: "#89b4fa"
    readonly property color cyan: "#89dceb"
    readonly property color red: "#f38ba8"
    readonly property color surface: "#313244"

    property string notificationCount: "󰂚 --"
    property string vpnIcon: "󰦞"
    property string vpnTip: "VPN disconnected"
    property string networkLabel: "󰤭 Offline"
    property string zigduckLabel: "🦆"
    property string timeLabel: "--:--"
    property bool dateMode: false
    property string searchQuery: ""

    // ---- Status commands -------------------------------------------------
    Process {
        id: notificationProcess
        command: ["sh", "-lc", "makoctl history 2>/dev/null | grep -c '^Notification'"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: shell.notificationCount = "󰂚 " + (text.trim() || "0")
        }
    }

    Process {
        id: vpnProcess
        command: ["sh", "-lc", "ifaces=$(ip -o link show type wireguard 2>/dev/null | awk -F': ' '{print $2}'); if [ -n \"$ifaces\" ]; then printf 'UP|%s' \"$(printf '%s\\n' \"$ifaces\" | head -n1)\"; else printf 'DOWN|' ; fi"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const value = text.trim().split("|")
                shell.vpnIcon = value[0] === "UP" ? "󰦝" : "󰦞"
                shell.vpnTip = value[0] === "UP" ? "VPN connected (" + (value[1] || "WireGuard") + ")" : "VPN disconnected"
            }
        }
    }

    Process {
        id: networkProcess
        command: ["sh", "-lc", "nmcli -t -f TYPE,STATE,CONNECTION device status 2>/dev/null | awk -F: '$2==\"connected\" && $1==\"wifi\" {print \"󰤨 \" $3; found=1; exit} $2==\"connected\" && $1==\"ethernet\" {print \"󰈀 Ethernet\"; found=1; exit} END {if (!found) print \"󰤭 Offline\"}'"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: shell.networkLabel = text.trim() || "󰤭 Offline"
        }
    }

    Process {
        id: zigduckProcess
        command: ["sh", "-lc", "count=$(zigduck-cli --get-notify 2>/dev/null | jq 'length' 2>/dev/null); case \"$count\" in ''|*[!0-9]*) count=0;; esac; if [ \"$count\" -gt 0 ]; then printf '🦆 %s' \"$count\"; else printf '🦆'; fi"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: shell.zigduckLabel = text.trim() || "🦆"
        }
    }

    Process {
        id: clockProcess
        command: ["date", shell.dateMode ? "+%d/%m/%Y" : "+%H:%M"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: shell.timeLabel = text.trim() || "--:--"
        }
    }

    // ---- Click actions ---------------------------------------------------
    Process { id: launcherAction; command: ["sh", "-lc", "hyprlauncher"] }
    Process { id: searchAction; command: ["sh", "-lc", "query=$1; [ -n \"$query\" ] || exit 0; result=$(fd --type f --hidden --exclude .git --exclude node_modules --exclude .cache --absolute-path --max-depth 6 . \"$HOME\" 2>/dev/null | fzf --filter \"$query\" | head -n 1); [ -n \"$result\" ] && xdg-open \"$result\"", "duckbar-search", shell.searchQuery] }
    Process { id: vpnAction; command: ["sh", "-lc", "yo vpn"] }
    Process { id: networkAction; command: ["nm-connection-editor"] }
    Process { id: duckPuckAction; command: ["sh", "-lc", "duckPUCK"] }
    Process { id: zigduckAction; command: ["sh", "-lc", "zigduck-qt"] }
    Process { id: powerAction; command: ["wlogout"] }
    Process { id: makoRestoreAction; command: ["sh", "-lc", "n=$(makoctl history 2>/dev/null | grep -c '^Notification'); for ((i=0; i<n; i++)); do makoctl restore; done"] }
    Process { id: makoClearAction; command: ["sh", "-lc", "makoctl dismiss --all --no-history; pkill mako; mako >/dev/null 2>&1 &"] }
    Process { id: mediaAction; command: ["sh", "-lc", "playerctl play-pause 2>/dev/null || true"] }
    Process { id: mediaPreviousAction; command: ["sh", "-lc", "playerctl previous 2>/dev/null || true"] }
    Process { id: mediaNextAction; command: ["sh", "-lc", "playerctl next 2>/dev/null || true"] }

    // Poll status periodically.
    Timer {
        interval: 5000
        repeat: true
        running: true
        onTriggered: {
            notificationProcess.running = true
            vpnProcess.running = true
            networkProcess.running = true
            clockProcess.running = true
        }
    }
    Timer {
        interval: 10000
        repeat: true
        running: true
        onTriggered: zigduckProcess.running = true
    }

    // ---- Panel -----------------------------------------------------------
    PanelWindow {
        id: panel
        anchors {
            top: true
            left: true
            right: true
        }
        implicitHeight: 34
        color: shell.bg
        focusable: true
        WlrLayershell.layer: WlrLayer.Top
        WlrLayershell.namespace: "duckbar"

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 7
            anchors.rightMargin: 7
            spacing: 5

            // LEFT: workspaces and launchers
            RowLayout {
                spacing: 3

                Repeater {
                    model: Hyprland.workspaces
                    delegate: WorkspaceButton {
                        required property var modelData
                        required property int index
                        workspaceData: modelData
                        itemIndex: index
                        accent: shell.green
                        foreground: shell.bg
                        Layout.preferredWidth: implicitWidth
                        Layout.preferredHeight: implicitHeight
                    }
                }

                Rectangle {
                    width: newWorkspaceLabel.implicitWidth + 20
                    height: 26
                    radius: 4
                    color: newWorkspaceMouse.containsMouse ? "#3a89b4fa" : "transparent"
                    scale: newWorkspaceMouse.containsMouse ? 1.08 : 1.0
                    Behavior on color { ColorAnimation { duration: 110 } }
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Text {
                        id: newWorkspaceLabel
                        anchors.centerIn: parent
                        text: "+"
                        color: newWorkspaceMouse.containsMouse ? "#ffffff" : shell.fg
                        font.pixelSize: 19
                        Behavior on color { ColorAnimation { duration: 110 } }
                    }
                    MouseArea {
                        id: newWorkspaceMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: Hyprland.usingLua ? Hyprland.dispatch('hl.dsp.focus({ workspace = "emptyn" })') : Hyprland.dispatch("workspace emptyn")
                    }
                }

                Rectangle {
                    width: overviewLabel.implicitWidth + 20
                    height: 26
                    radius: 4
                    color: overviewMouse.containsMouse ? "#3a89b4fa" : "transparent"
                    scale: overviewMouse.containsMouse ? 1.08 : 1.0
                    Behavior on color { ColorAnimation { duration: 110 } }
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Text {
                        id: overviewLabel
                        anchors.centerIn: parent
                        text: "OVERVIEW"
                        color: overviewMouse.containsMouse ? "#ffffff" : shell.fg
                        font.pixelSize: 11
                        Behavior on color { ColorAnimation { duration: 110 } }
                    }
                    MouseArea {
                        id: overviewMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: workspaceOverview.toggle()
                    }
                }

                Text { text: "│"; color: shell.muted; leftPadding: 3; rightPadding: 3 }

                Rectangle {
                    width: launcherIcon.implicitWidth + 20
                    height: 26
                    radius: 4
                    color: launcherMouse.containsMouse ? "#3a89b4fa" : "transparent"
                    Behavior on color { ColorAnimation { duration: 110 } }
                    Text {
                        id: launcherIcon
                        anchors.centerIn: parent
                        text: "󰀻"
                        color: shell.blue
                        font.pixelSize: 17
                    }
                    MouseArea {
                        id: launcherMouse
                        hoverEnabled: true
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: launcherAction.running = true
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 175
                    Layout.preferredHeight: 25
                    radius: 5
                    color: "#263c4b"
                    border.color: searchInput.activeFocus ? shell.cyan : "#4b89dceb"
                    border.width: 1
                    Behavior on border.color { ColorAnimation { duration: 110 } }
                    Row {
                        anchors.fill: parent
                        anchors.leftMargin: 8
                        anchors.rightMargin: 8
                        spacing: 7
                        Text {
                            text: "󰍉"
                            color: shell.cyan
                            font.pixelSize: 14
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Item {
                            width: parent.width - 25
                            height: parent.height

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    panel.requestActivate()
                                    searchInput.forceActiveFocus()
                                }
                            }

                            TextInput {
                                id: searchInput
                                anchors.fill: parent
                                color: shell.fg
                                font.pixelSize: 12
                                verticalAlignment: TextInput.AlignVCenter
                                selectionColor: shell.blue
                                selectedTextColor: shell.bg
                                selectByMouse: true
                                clip: true
                                onAccepted: {
                                    shell.searchQuery = text.trim()
                                    if (shell.searchQuery.length > 0)
                                        searchAction.running = true
                                    focus = false
                                }
                                Keys.onEscapePressed: {
                                    text = ""
                                    focus = false
                                }
                            }

                            Text {
                                anchors.fill: parent
                                verticalAlignment: Text.AlignVCenter
                                text: "Search ..."
                                color: shell.muted
                                font.pixelSize: 12
                                visible: !searchInput.activeFocus && searchInput.text.length === 0
                                enabled: false
                            }
                        }
                    }
                }

            }

            Item { Layout.fillWidth: true }

            // RIGHT: system indicators
            RowLayout {
                spacing: 3

                Text { text: "│"; color: shell.muted }



                Text {
                    text: "󰚌"
                    color: mediaMouse.containsMouse ? "#ffffff" : "#94e2d5"
                    Behavior on color { ColorAnimation { duration: 110 } }
                    font.pixelSize: 15
                    scale: mediaMouse.containsMouse ? 1.08 : 1.0
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Rectangle { anchors.fill: parent; radius: 4; color: mediaMouse.containsMouse ? "#3a89b4fa" : "transparent"; z: -1; Behavior on color { ColorAnimation { duration: 110 } } }
                    padding: 5
                    MouseArea {
                        id: mediaMouse
                        hoverEnabled: true
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: mediaAction.running = true
                    }
                }

                Text { text: "│"; color: shell.muted }

                Text {
                    text: "🏒"
                    color: duckPuckMouse.containsMouse ? "#ffffff" : shell.fg
                    font.pixelSize: 14
                    scale: duckPuckMouse.containsMouse ? 1.08 : 1.0
                    Rectangle { anchors.fill: parent; radius: 4; color: duckPuckMouse.containsMouse ? "#3a89b4fa" : "transparent"; z: -1; Behavior on color { ColorAnimation { duration: 110 } } }
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Behavior on color { ColorAnimation { duration: 110 } }
                    leftPadding: 5
                    rightPadding: 5
                    MouseArea {
                        id: duckPuckMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: duckPuckAction.running = true
                    }
                }

                Text {
                    text: shell.zigduckLabel
                    color: zigduckMouse.containsMouse ? "#ffffff" : shell.fg
                    font.pixelSize: 14
                    scale: zigduckMouse.containsMouse ? 1.08 : 1.0
                    Rectangle { anchors.fill: parent; radius: 4; color: zigduckMouse.containsMouse ? "#3a89b4fa" : "transparent"; z: -1; Behavior on color { ColorAnimation { duration: 110 } } }
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Behavior on color { ColorAnimation { duration: 110 } }
                    leftPadding: 5
                    rightPadding: 5
                    MouseArea {
                        id: zigduckMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: zigduckAction.running = true
                    }
                }

                Text { text: "│"; color: shell.muted }

                Text {
                    text: shell.vpnIcon
                    color: vpnMouse.containsMouse ? "#ffffff" : (shell.vpnIcon === "󰦝" ? "#a6e3a1" : shell.red)
                    font.pixelSize: 15
                    scale: vpnMouse.containsMouse ? 1.08 : 1.0
                    Rectangle { anchors.fill: parent; radius: 4; color: vpnMouse.containsMouse ? "#3a89b4fa" : "transparent"; z: -1; Behavior on color { ColorAnimation { duration: 110 } } }
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Behavior on color { ColorAnimation { duration: 110 } }
                    leftPadding: 6
                    rightPadding: 6
                    MouseArea {
                        id: vpnMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: vpnAction.running = true
                    }
                }

                NetworkControl {
                    foreground: shell.fg
                    accent: shell.cyan
                }

                Text { text: "│"; color: shell.muted }

                AudioControl {
                    device: "@DEFAULT_AUDIO_SOURCE@"
                    icon: "󰍬"
                    mutedIcon: "󰍭"
                    tooltip: "Microphone"
                    accent: "#a6e3a1"
                    foreground: shell.fg
                }

                AudioControl {
                    device: "@DEFAULT_AUDIO_SINK@"
                    icon: "󰕾"
                    mutedIcon: "󰖁"
                    tooltip: "Speaker volume"
                    accent: "#a6e3a1"
                    foreground: shell.fg
                }

                Text { text: "│"; color: shell.muted }

                BrightnessControl {
                    foreground: shell.fg
                    accent: "#f9e2af"
                }

                Text { text: "│"; color: shell.muted }

                CalendarControl {
                    foreground: shell.fg
                    accent: shell.cyan
                }

                Text {
                    text: shell.timeLabel
                    color: clockMouse.containsMouse ? "#ffffff" : shell.fg
                    Behavior on color { ColorAnimation { duration: 110 } }
                    font.pixelSize: 13
                    scale: clockMouse.containsMouse ? 1.08 : 1.0
                    Rectangle { anchors.fill: parent; radius: 4; color: clockMouse.containsMouse ? "#3a89b4fa" : "transparent"; z: -1; Behavior on color { ColorAnimation { duration: 110 } } }
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    leftPadding: 8
                    rightPadding: 8
                    MouseArea {
                        id: clockMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            shell.dateMode = !shell.dateMode
                            clockProcess.running = true
                        }
                    }
                }

                Text { text: "│"; color: shell.muted }

                Text {
                    text: "󰐥"
                    color: powerMouse.containsMouse ? "#ffffff" : shell.red
                    Behavior on color { ColorAnimation { duration: 110 } }
                    font.pixelSize: 17
                    scale: powerMouse.containsMouse ? 1.08 : 1.0
                    Rectangle { anchors.fill: parent; radius: 4; color: powerMouse.containsMouse ? "#3a89b4fa" : "transparent"; z: -1; Behavior on color { ColorAnimation { duration: 110 } } }
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    leftPadding: 9
                    rightPadding: 9
                    MouseArea {
                        id: powerMouse
                        hoverEnabled: true
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: powerAction.running = true
                    }
                }
            }
        }

        // Center cluster: media controls, notifications, then weather.
        RowLayout {
            anchors.centerIn: parent
            spacing: 3

                Text {
                    text: "♥"
                    color: heartMouse.containsMouse ? "#ffffff" : "#f38ba8"
                    font.pixelSize: 16
                    scale: heartMouse.containsMouse ? 1.08 : 1.0
                    Behavior on color { ColorAnimation { duration: 110 } }
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Rectangle {
                        anchors.fill: parent
                        radius: 4
                        color: heartMouse.containsMouse ? "#3a89b4fa" : "transparent"
                        z: -1
                        Behavior on color { ColorAnimation { duration: 110 } }
                    }
                    leftPadding: 4
                    rightPadding: 4
                    MouseArea {
                        id: heartMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                    }
                }

                Text {
                    text: "󰒮"
                    color: previousMouse.containsMouse ? "#ffffff" : shell.fg
                    font.pixelSize: 15
                    scale: previousMouse.containsMouse ? 1.08 : 1.0
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Behavior on color { ColorAnimation { duration: 110 } }
                    Rectangle { anchors.fill: parent; radius: 4; color: previousMouse.containsMouse ? "#3a89b4fa" : "transparent"; z: -1; Behavior on color { ColorAnimation { duration: 110 } } }
                    leftPadding: 4
                    rightPadding: 4
                    MouseArea {
                        id: previousMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: mediaPreviousAction.running = true
                    }
                }

                Text {
                    text: "󰏤"
                    color: playPauseMouse.containsMouse ? "#ffffff" : shell.fg
                    font.pixelSize: 15
                    scale: playPauseMouse.containsMouse ? 1.08 : 1.0
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Behavior on color { ColorAnimation { duration: 110 } }
                    Rectangle { anchors.fill: parent; radius: 4; color: playPauseMouse.containsMouse ? "#3a89b4fa" : "transparent"; z: -1; Behavior on color { ColorAnimation { duration: 110 } } }
                    leftPadding: 4
                    rightPadding: 4
                    MouseArea {
                        id: playPauseMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: mediaAction.running = true
                    }
                }

                Text {
                    text: "󰒭"
                    color: nextMouse.containsMouse ? "#ffffff" : shell.fg
                    font.pixelSize: 15
                    scale: nextMouse.containsMouse ? 1.08 : 1.0
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Behavior on color { ColorAnimation { duration: 110 } }
                    Rectangle { anchors.fill: parent; radius: 4; color: nextMouse.containsMouse ? "#3a89b4fa" : "transparent"; z: -1; Behavior on color { ColorAnimation { duration: 110 } } }
                    leftPadding: 4
                    rightPadding: 4
                    MouseArea {
                        id: nextMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: mediaNextAction.running = true
                    }
                }

                Item { Layout.preferredWidth: 26 }

            Rectangle {
                height: 26
                width: notificationText.implicitWidth + 20
                radius: 4
                color: notificationMouse.containsMouse ? "#3a89b4fa" : "transparent"
                Text {
                    id: notificationText
                    anchors.centerIn: parent
                    text: shell.notificationCount
                    color: shell.fg
                    font.pixelSize: 13
                }
                MouseArea {
                    id: notificationMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    acceptedButtons: Qt.LeftButton | Qt.RightButton
                    onClicked: mouse.button === Qt.RightButton
                               ? makoClearAction.running = true
                               : makoRestoreAction.running = true
                }
            }

            Item { Layout.preferredWidth: 26 }

                WeatherControl {
                    foreground: shell.fg
                    accent: shell.cyan
                }
        }
    }
}
