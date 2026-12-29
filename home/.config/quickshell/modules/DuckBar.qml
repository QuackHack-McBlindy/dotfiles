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
import "."

ShellRoot {
    id: shell

    IpcHandler {
        target: "duckbar"

        function toggleMedia(): void {
            shell.mediaPopupVisible = !shell.mediaPopupVisible
            if (shell.mediaPopupVisible)
                mediaPopupDismissTimer.stop()
        }

        function openMedia(): void {
            shell.mediaPopupVisible = true
            mediaPopupDismissTimer.stop()
        }

        function closeMedia(): void {
            shell.mediaPopupVisible = false
            mediaPopupDismissTimer.stop()
        }

        function toggleTransport(): void {
            transportWindow.visible = !transportWindow.visible
        }

        function openTransport(): void {
            transportWindow.visible = true
        }

        function closeTransport(): void {
            transportWindow.visible = false
        }

        function toggleWlogout(): void {
            shell.wlogoutShown = !shell.wlogoutShown
        }


    }

    ShortcutBar {
        id: shortcutBar
        shown: shell.shortcutsVisible
    }

    NotificationCenter { id: notificationCenter }

    WorkspaceOverview {
        id: workspaceOverview
        backgroundColor: shell.bg
        panelColor: shell.surface
        textColor: shell.fg
        mutedColor: shell.muted
        accentColor: shell.green
    }

    readonly property color bg: "#1e1e2e"
    readonly property color fg: "#cdd6f4"
    readonly property color green: "#35d875"
    readonly property color muted: "#6c7086"
    readonly property color blue: "#89b4fa"
    readonly property color cyan: "#89dceb"
    readonly property color red: "#f38ba8"
    readonly property color surface: "#313244"

    property string notificationCount: "󰂚 0"
    property string vpnIcon: "󰦞"
    property string vpnTip: "VPN disconnected"
    property string networkLabel: "󰤭 Offline"
    property string zigduckLabel: "🦆"
    property string timeLabel: "--:--"
    property bool dateMode: false
    property bool shortcutsVisible: false
    property bool mediaControlsHovered: false
    property bool mediaPopupVisible: false
    property bool wlogoutShown: false
    property string mediaPlaybackStatus: "Stopped"
    property string searchQuery: ""
    property string selectedSearchPath: ""
    property int selectedSearchIndex: 0

    FileView {
        id: mediaPopupConfig
        path: Quickshell.env("HOME") + "/.config/quickshell/media-popup-config.json"
        watchChanges: true
        JsonAdapter {
            id: mediaPopupSettings
            property bool autoHide: true
            property int hideDelaySeconds: 2
        }
        onLoadFailed: writeAdapter()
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


    Process {
        id: mediaStatusProcess
        command: ["sh", "-lc", "player=$(playerctl -l 2>/dev/null | while IFS= read -r p; do [ \"$(playerctl -p \"$p\" status 2>/dev/null)\" = Playing ] && { printf \"%s\" \"$p\"; break; }; done); [ -n \"$player\" ] || player=$(playerctl -l 2>/dev/null | head -n1); [ -n \"$player\" ] && playerctl -p \"$player\" status 2>/dev/null || echo Stopped"]
        running: true
        stdout: StdioCollector { onStreamFinished: shell.mediaPlaybackStatus = text.trim() || "Stopped" }
    }


    Process { id: launcherAction; command: ["sh", "-lc", "hyprlauncher"] }
    Process { id: searchOpenAction; command: ["xdg-open", shell.selectedSearchPath] }

    TransportWindow { id: transportWindow }

    WLogout {
        id: wlogout
        shown: shell.wlogoutShown
        onCloseRequested: shell.wlogoutShown = false
        LogoutButton { command: "hyprlock";              text: "LOCK";      icon: "lock";      buttonColor: "#FFA500" }
        LogoutButton { command: "systemctl hibernate";   text: "HIBERNATE"; icon: "hibernate"; buttonColor: "#0000FF" }
        LogoutButton { command: "systemctl suspend";     text: "SUSPEND";   icon: "suspend";   buttonColor: "#FFFF00" }
        LogoutButton { command: "hyprctl dispatch exit"; text: "LOGOUT";    icon: "logout";    buttonColor: "#808080" }
        LogoutButton { command: "systemctl reboot";      text: "REBOOT";    icon: "reboot";    buttonColor: "#008000" }
        LogoutButton { command: "systemctl poweroff";    text: "SHUTDOWN";  icon: "shutdown";  buttonColor: "#FF0000" }
    }


    MediaPlayerPopup {
        id: mediaPlayerPopup
        visible: shell.mediaPopupVisible
        onHoverChanged: isHovered => {
            if (isHovered) mediaPopupDismissTimer.stop()
            else if (!shell.mediaControlsHovered && shell.mediaPopupVisible
                    && mediaPopupSettings.autoHide)
                mediaPopupDismissTimer.restart()
        }
    }

    Timer {
        id: mediaPopupDismissTimer
        interval: Math.max(0, mediaPopupSettings.hideDelaySeconds) * 1000
        repeat: false
        onTriggered: {
            if (mediaPopupSettings.autoHide
                    && !shell.mediaControlsHovered && !mediaPlayerPopup.hovered)
                shell.mediaPopupVisible = false
        }
    }

    function showMediaPopup() {
        mediaControlsHovered = true
        mediaPopupVisible = true
        mediaPopupDismissTimer.stop()
    }

    function leaveMediaControls() {
        mediaControlsHovered = false
        if (mediaPopupSettings.autoHide)
            mediaPopupDismissTimer.restart()
        else
            mediaPopupDismissTimer.stop()
    }

    SearchResults {
        id: searchResults
        query: searchInput.text.trim()
        anchorItem: searchInput
        onOpenRequested: path => {
            shell.selectedSearchPath = path
            searchOpenAction.running = true
            searchInput.text = ""
            searchInput.focus = false
        }
    }
    Process { id: vpnAction; command: ["sh", "-lc", "yo vpn"] }
    Process { id: networkAction; command: ["nm-connection-editor"] }
    Process { id: duckPuckAction; command: ["sh", "-lc", "duckPUCK"] }
    Process { id: zigduckAction; command: ["sh", "-lc", "zigduck-qt"] }
    Process { id: mediaAction; command: ["sh", "-lc", "player=$(playerctl -l 2>/dev/null | while IFS= read -r p; do [ \"$(playerctl -p \"$p\" status 2>/dev/null)\" = Playing ] && { printf \"%s\" \"$p\"; break; }; done); [ -n \"$player\" ] || player=$(playerctl -l 2>/dev/null | head -n1); if [ -n \"$player\" ]; then playerctl -p \"$player\" play-pause; else playlist=$(jq -r '.defaultPlaylist // \"/Pool/playlist.m3u\"' \"$HOME/.config/quickshell/media-config.json\" 2>/dev/null); [ -n \"$playlist\" ] || playlist=/Pool/playlist.m3u; mpv --playlist=\"$playlist\"; fi"] }
    Process { id: mediaPreviousAction; command: ["sh", "-lc", "player=$(playerctl -l 2>/dev/null | while IFS= read -r p; do [ \"$(playerctl -p \"$p\" status 2>/dev/null)\" = Playing ] && { printf \"%s\" \"$p\"; break; }; done); [ -n \"$player\" ] || player=$(playerctl -l 2>/dev/null | head -n1); [ -n \"$player\" ] && playerctl -p \"$player\" previous"] }
    Process { id: mediaNextAction; command: ["sh", "-lc", "player=$(playerctl -l 2>/dev/null | while IFS= read -r p; do [ \"$(playerctl -p \"$p\" status 2>/dev/null)\" = Playing ] && { printf \"%s\" \"$p\"; break; }; done); [ -n \"$player\" ] || player=$(playerctl -l 2>/dev/null | head -n1); [ -n \"$player\" ] && playerctl -p \"$player\" next"] }

    Timer {
        interval: 1000
        repeat: true
        running: true
        onTriggered: mediaStatusProcess.running = true
    }


    Timer {
        interval: 5000
        repeat: true
        running: true
        onTriggered: {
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

            RowLayout {
                spacing: 3

                Rectangle {
                    width: 30
                    height: 26
                    radius: 4
                    color: shortcutsMouse.containsMouse
                           ? "#3a89b4fa"
                           : (shell.shortcutsVisible ? "#354b89fa" : "transparent")
                    scale: shortcutsMouse.containsMouse ? 1.08 : 1.0
                    Behavior on color { ColorAnimation { duration: 110 } }
                    Behavior on scale { NumberAnimation { duration: 110 } }


                    Text {
                        anchors.centerIn: parent
                        text: "󰌌"
                        color: shell.shortcutsVisible ? shell.blue
                              : (shortcutsMouse.containsMouse ? "#ffffff" : shell.fg)
                        font.pixelSize: 17
                        Behavior on color { ColorAnimation { duration: 110 } }
                    }

                    MouseArea {
                        id: shortcutsMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: shell.shortcutsVisible = !shell.shortcutsVisible
                    }
                }

                Text { text: "│"; color: shell.muted; leftPadding: 2; rightPadding: 2 }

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
                                    if (searchResults.results.length > 0)
                                        searchResults.openSelected()
                                }
                                Keys.onUpPressed: {
                                    searchResults.selectedIndex = Math.max(0, searchResults.selectedIndex - 1)
                                    event.accepted = true
                                }
                                Keys.onDownPressed: {
                                    searchResults.selectedIndex = Math.max(0, Math.min(searchResults.results.length - 1, searchResults.selectedIndex + 1))
                                    event.accepted = true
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

            RowLayout {
                spacing: 3

                Text { text: "│"; color: shell.muted }



                Text {
                    text: "🚦"
                    color: transportMouse.containsMouse ? "#ffffff" : "#94e2d5"
                    Behavior on color { ColorAnimation { duration: 110 } }
                    font.pixelSize: 15
                    scale: transportMouse.containsMouse ? 1.08 : 1.0
                    Behavior on scale { NumberAnimation { duration: 110 } }
                    Rectangle { anchors.fill: parent; radius: 4; color: transportMouse.containsMouse ? "#3a89b4fa" : "transparent"; z: -1; Behavior on color { ColorAnimation { duration: 110 } } }
                    padding: 5
                    MouseArea {
                        id: transportMouse
                        hoverEnabled: true
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: transportWindow.visible = true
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
                        onClicked: shell.wlogoutShown = true       // ← NEW
                    }
                }
            }
        }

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
                        onEntered: shell.showMediaPopup()
                        onExited: shell.leaveMediaControls()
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
                        onEntered: shell.showMediaPopup()
                        onExited: shell.leaveMediaControls()
                        cursorShape: Qt.PointingHandCursor
                        onClicked: mediaPreviousAction.running = true
                    }
                }

                Text {
                    text: shell.mediaPlaybackStatus === "Playing" ? "󰏤" : "󰐊"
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
                        onEntered: shell.showMediaPopup()
                        onExited: shell.leaveMediaControls()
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
                        onEntered: shell.showMediaPopup()
                        onExited: shell.leaveMediaControls()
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
                    text: "󰂚 " + notificationCenter.history.length
                    color: shell.fg
                    font.pixelSize: 13
                }
                MouseArea {
                    id: notificationMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    acceptedButtons: Qt.LeftButton | Qt.RightButton
                    cursorShape: Qt.PointingHandCursor
                    onClicked: mouse => {
                        if (mouse.button === Qt.RightButton)
                            notificationCenter.clearHistory()
                        else
                            notificationCenter.openHistory()
                    }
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
