// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/MediaPlayerPopup.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★



import QtQuick
import QtQuick.Window
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import Quickshell.Io

Window {
    id: root

    property bool hovered: false
    property string trackTitle: "Nothing playing"
    property string trackArtist: "Start playback to see media"
    property string trackAlbum: ""
    property string artUrl: ""
    property var spectrumLevels: [0, 0, 0, 0]
    property string playbackStatus: "Stopped"
    property int trackLength: 0
    property real position: 0
    readonly property real progress: trackLength > 0
        ? Math.max(0, Math.min(1, position / trackLength)) : 0

    signal hoverChanged(bool hovered)

    visible: false
    title: "Qwackify"
    flags: Qt.Window | Qt.FramelessWindowHint
    x: Math.max(0, (Screen.width - width) / 2)
    y: 40
    width: 400
    height: 450
    color: "transparent"
    onVisibleChanged: {
        if (visible) {
            raise()
            requestActivate()
        }
    }

    function formatTime(seconds) {
        const value = Math.max(0, Math.floor(Number(seconds) || 0))
        const minutes = Math.floor(value / 60)
        const remainder = value % 60
        return minutes + ":" + (remainder < 10 ? "0" : "") + remainder
    }

    Process {
        id: metadataProcess
        command: ["sh", "-lc",
            "player=$(playerctl -l 2>/dev/null | while IFS= read -r p; do [ \"$(playerctl -p \"$p\" status 2>/dev/null)\" = Playing ] && { printf '%s' \"$p\"; break; }; done); [ -n \"$player\" ] || player=$(playerctl -l 2>/dev/null | head -n1); [ -n \"$player\" ] && playerctl -p \"$player\" metadata --format '{{title}}|~|{{artist}}|~|{{album}}|~|{{mpris:length}}|~|{{mpris:artUrl}}' 2>/dev/null || true"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const fields = text.trim().split("|~|")
                if (fields.length >= 3) {
                    root.trackTitle = fields[0] || "Unknown track"
                    root.trackArtist = fields[1] || "Unknown artist"
                    root.trackAlbum = fields[2] || ""
                    root.artUrl = fields.length > 4 ? fields[4] : ""
                    root.trackLength = fields.length > 3
                        ? Math.floor(Number(fields[3]) / 1000000) || 0 : 0
                } else {
                    root.trackTitle = "Nothing playing"
                    root.trackArtist = "Start playback to see media"
                    root.trackAlbum = ""
                    root.artUrl = ""
                    root.playbackStatus = "Stopped"
                    root.trackLength = 0
                    root.position = 0
                }
            }
        }
    }

    Process {
        id: statusProcess
        command: ["sh", "-lc", "player=$(playerctl -l 2>/dev/null | while IFS= read -r p; do [ \"$(playerctl -p \"$p\" status 2>/dev/null)\" = Playing ] && { printf '%s' \"$p\"; break; }; done); [ -n \"$player\" ] || player=$(playerctl -l 2>/dev/null | head -n1); [ -n \"$player\" ] && playerctl -p \"$player\" status 2>/dev/null || echo Stopped"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: root.playbackStatus = text.trim() || "Stopped"
        }
    }

    Process {
        id: positionProcess
        command: ["sh", "-lc", "player=$(playerctl -l 2>/dev/null | while IFS= read -r p; do [ \"$(playerctl -p \"$p\" status 2>/dev/null)\" = Playing ] && { printf '%s' \"$p\"; break; }; done); [ -n \"$player\" ] || player=$(playerctl -l 2>/dev/null | head -n1); [ -n \"$player\" ] && playerctl -p \"$player\" position 2>/dev/null || echo 0"]
        stdout: StdioCollector {
            onStreamFinished: root.position = Math.max(0, Number(text.trim()) || 0)
        }
    }

    Process {
        id: cavaProcess
        command: ["cava", "-p", Quickshell.shellPath("media-cava.conf")]
        running: root.visible
        stdout: SplitParser {
            splitMarker: "\n"
            onRead: data => {
                const values = data.trim().replace(/;$/, "").split(";")
                    .map(v => Math.max(0, Math.min(100, Number(v) || 0)))
                if (values.length >= 4) root.spectrumLevels = values.slice(0, 4)
            }
        }
        stderr: StdioCollector {
            onStreamFinished: {
                if (text.trim().length) console.warn("DuckBar CAVA:", text.trim())
            }
        }
        onExited: (exitCode, exitStatus) => {
            if (exitCode !== 0)
                console.warn("DuckBar CAVA exited with code", exitCode)
        }
    }

    Process { id: previousProcess; command: ["sh", "-lc", "player=$(playerctl -l 2>/dev/null | while IFS= read -r p; do [ \"$(playerctl -p \"$p\" status 2>/dev/null)\" = Playing ] && { printf \"%s\" \"$p\"; break; }; done); [ -n \"$player\" ] || player=$(playerctl -l 2>/dev/null | head -n1); [ -n \"$player\" ] && playerctl -p \"$player\" previous"]; onExited: { statusProcess.running = true; metadataProcess.running = true } }
    Process {
        id: toggleProcess
        command: ["sh", "-lc",
            "player=$(playerctl -l 2>/dev/null | while IFS= read -r p; do [ \"$(playerctl -p \"$p\" status 2>/dev/null)\" = Playing ] && { printf '%s' \"$p\"; break; }; done); [ -n \"$player\" ] || player=$(playerctl -l 2>/dev/null | head -n1); if [ -n \"$player\" ]; then playerctl -p \"$player\" play-pause; else playlist=$(jq -r '.defaultPlaylist // \"/Pool/playlist.m3u\"' \"$HOME/.config/quickshell/media-config.json\" 2>/dev/null); [ -n \"$playlist\" ] || playlist=/Pool/playlist.m3u; mpv --playlist=\"$playlist\"; fi"]
        onExited: { statusProcess.running = true; metadataProcess.running = true }
    }
    Process { id: nextProcess; command: ["sh", "-lc", "player=$(playerctl -l 2>/dev/null | while IFS= read -r p; do [ \"$(playerctl -p \"$p\" status 2>/dev/null)\" = Playing ] && { printf \"%s\" \"$p\"; break; }; done); [ -n \"$player\" ] || player=$(playerctl -l 2>/dev/null | head -n1); [ -n \"$player\" ] && playerctl -p \"$player\" next"]; onExited: { statusProcess.running = true; metadataProcess.running = true } }

    Timer {
        interval: 1000
        repeat: true
        running: root.visible
        onTriggered: {
            positionProcess.running = true
            statusProcess.running = true
        }
    }
    Timer {
        interval: 3000
        repeat: true
        running: root.visible
        onTriggered: metadataProcess.running = true
    }

    PlaylistWindow {
        id: playlistWindow
    }

    Rectangle {
        id: playerCard
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        width: 380
        height: 430
        radius: 12
        color: "#10151e"
        border.width: 1
        border.color: "#00d9ff"
        clip: true

        HoverHandler {
            onHoveredChanged: {
                root.hovered = hovered
                root.hoverChanged(hovered)
            }
        }

        RowLayout {
            anchors.fill: parent
            spacing: 0

            ColumnLayout {
                Layout.preferredWidth: 380
                Layout.fillHeight: true
                Layout.margins: 12
                spacing: 3

                Text {
                    Layout.fillWidth: true
                    text: root.trackTitle
                    color: "#edf2f7"
                    font.pixelSize: 18
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    elide: Text.ElideRight
                }

                RowLayout {
                    Layout.fillWidth: true
                    Item { Layout.fillWidth: true }
                    Rectangle { width: 7; height: 7; radius: 4; color: root.playbackStatus === "Playing" ? "#39ff14" : "#596477" }
                    Text { text: root.playbackStatus.toUpperCase(); color: "#a6b5c5"; font.pixelSize: 9; font.bold: true }
                }

                Item {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.preferredWidth: 240
                    Layout.preferredHeight: 240

                    Rectangle {
                        id: circularCover
                        anchors.centerIn: parent
                        width: 88
                        height: 88
                        radius: width / 2
                        color: "#101b2b"
                        clip: true

                        Image {
                            id: coverArt
                            anchors.fill: parent
                            source: root.artUrl
                            fillMode: Image.PreserveAspectCrop
                            asynchronous: true
                            cache: true
                            visible: status === Image.Ready
                        }

                        Text {
                            anchors.centerIn: parent
                            text: "♫"
                            color: "#00f5ff"
                            font.pixelSize: 42
                            visible: coverArt.status !== Image.Ready
                        }
                    }


                    Repeater {
                        model: 48
                        delegate: Rectangle {
                            required property int index
                            property real angle: (index / 48) * Math.PI * 2 - Math.PI / 2
                            property real level: root.spectrumLevels[index % 4] / 100
                            property real barLength: 6 + 68 * Math.pow(level, 1.35)
                            width: barLength
                            height: 6
                            radius: 3
                            color: Qt.hsva((index / 48 + level * 0.5) % 1, 1.0, 1.0, 1.0)
                            Behavior on color { ColorAnimation { duration: 130 } }
                            x: 120 + Math.cos(angle) * (44 + barLength / 2) - width / 2
                            y: 120 + Math.sin(angle) * (44 + barLength / 2) - height / 2
                            rotation: angle * 180 / Math.PI
                            transformOrigin: Item.Center
                        }
                    }
                }

                Text {
                    Layout.fillWidth: true
                    text: root.trackArtist + (root.trackAlbum.length ? "  ·  " + root.trackAlbum : "")
                    color: "#91a0b3"
                    font.pixelSize: 10
                    horizontalAlignment: Text.AlignHCenter
                    elide: Text.ElideRight
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 4
                    radius: 2
                    color: "#25354d"
                    Rectangle { width: parent.width * root.progress; height: parent.height; radius: 2; color: "#72d6cf" }
                }

                RowLayout {
                    Layout.fillWidth: true
                    Text { text: root.formatTime(root.position); color: "#7f8da1"; font.pixelSize: 9; font.family: "monospace" }
                    Item { Layout.fillWidth: true }
                    Text { text: root.trackLength > 0 ? root.formatTime(root.trackLength) : "--:--"; color: "#7f8da1"; font.pixelSize: 9; font.family: "monospace" }
                }

                RowLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: 42
                    Layout.rightMargin: 42
                    spacing: 8
                    Repeater {
                        model: [
                            { glyph: "󰋑", tint: "#ff5575", action: "favorite" },
                            { glyph: "󰝚", tint: "#00e5ff", action: "playlist" },
                            { glyph: "󰆴", tint: "#ff7188", action: "remove" }
                        ]
                        delegate: Item {
                            required property var modelData
                            Layout.fillWidth: true
                            height: 42
                            Text {
                                anchors.centerIn: parent
                                text: modelData.glyph
                                color: modelData.tint
                                font.pixelSize: 44
                            }
                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    if (modelData.action === "playlist") {
                                        playlistWindow.visible = !playlistWindow.visible
                                        if (playlistWindow.visible) {
                                            playlistWindow.raise()
                                            playlistWindow.requestActivate()
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                RowLayout {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.fillWidth: true
                    Layout.leftMargin: 42
                    Layout.rightMargin: 42
                    spacing: 8
                    Repeater {
                        model: [
                            { glyph: "󰒮", action: "previous" },
                            { glyph: root.playbackStatus === "Playing" ? "󰏤" : "󰐊", action: "toggle" },
                            { glyph: "󰒭", action: "next" }
                        ]
                        delegate: Item {
                            required property var modelData
                            Layout.fillWidth: true
                            height: 46
                            Text {
                                anchors.centerIn: parent
                                text: modelData.glyph
                                color: modelData.action === "toggle" ? "#00e5ff" : "#edf5ff"
                                font.pixelSize: modelData.action === "toggle" ? 48 : 44
                            }
                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    if (modelData.action === "previous") previousProcess.running = true
                                    else if (modelData.action === "next") nextProcess.running = true
                                    else toggleProcess.running = true
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
