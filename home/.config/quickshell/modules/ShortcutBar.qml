// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/modules/ShortcutBar.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★


import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

Item {
    id: root

    property bool shown: false
    property string selectedPath: ""
    property string selectedCommand: "xdg-open"

    function openPath(path, command) {
        const home = Quickshell.env("HOME")
        if (!path || !home)
            return

        if (path === "~")
            selectedPath = home
        else if (path.startsWith("~/"))
            selectedPath = home + path.slice(1)
        else if (path === "$HOME")
            selectedPath = home
        else if (path.startsWith("$HOME/"))
            selectedPath = home + path.slice(5)
        else
            selectedPath = path

        if (command === "$FILE_MANAGER")
            selectedCommand = Quickshell.env("FILE_MANAGER") || "xdg-open"
        else if (command === "$EDITOR")
            selectedCommand = Quickshell.env("EDITOR") || "vi"
        else
            selectedCommand = command || "xdg-open"

        openShortcut.running = true
    }

    FileView {
        id: shortcutConfig
        path: Quickshell.env("HOME") + "/.config/quickshell/shortcut-config.json"
        watchChanges: true

        JsonAdapter {
            property real idleOpacity: 12
            property var shortcuts: [
                { "text": "Home", "icon": "󰋜", "path": Quickshell.env("HOME") },
                { "text": "Documents", "icon": "󰈙", "path": Quickshell.env("HOME") + "/Documents" },
                { "text": "Downloads", "icon": "󰇚", "path": Quickshell.env("HOME") + "/Downloads" },
                { "text": "Pictures", "icon": "󰉏", "path": Quickshell.env("HOME") + "/Pictures" }
            ]
        }

        onLoadFailed: writeAdapter()
    }

    Process {
        id: openShortcut
        command: [root.selectedCommand, root.selectedPath]
    }


    Component {
        id: shortcutEntry

        Column {
            id: entryColumn
            required property var modelData
            property bool expanded: false
            property int level: parent && parent.level !== undefined ? parent.level + 1 : 0
            width: 56
            spacing: 1

            Rectangle {
                width: parent.width
                height: 42
                radius: 7
                color: entryMouse.containsMouse ? "#3389b4fa" : "transparent"

                Behavior on color {
                    ColorAnimation { duration: 110 }
                }

                Column {
                    x: entryColumn.level * 6
                    width: parent.width - 6 - entryColumn.level * 6
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 1

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: modelData.icon || "󰉋"
                        color: entryMouse.containsMouse ? "#ffffff" : "#89b4fa"
                        font.pixelSize: 19
                    }

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: parent.width
                        text: modelData.text || ""
                        color: "#cdd6f4"
                        font.pixelSize: 9
                        horizontalAlignment: Text.AlignHCenter
                        elide: Text.ElideRight
                    }
                }

                Text {
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.rightMargin: 3
                    text: entryColumn.expanded ? "⌄" : "›"
                    visible: modelData.children && modelData.children.length > 0
                    color: "#cdd6f4"
                    font.pixelSize: 12
                }

                MouseArea {
                    id: entryMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        if (modelData.children && modelData.children.length > 0)
                            entryColumn.expanded = !entryColumn.expanded
                        else
                            root.openPath(modelData.path, modelData.command)
                    }
                }
            }

            Repeater {
                model: entryColumn.expanded && modelData.children ? modelData.children : []
                delegate: shortcutEntry
            }
        }
    }

    PanelWindow {
        id: panel
        visible: root.shown
        anchors {
            left: true
            top: true
        }
        margins {
            left: 8
            top: 10
        }
        implicitWidth: 62
        implicitHeight: contentColumn.implicitHeight + 12
        color: "transparent"
        exclusiveZone: 0
        WlrLayershell.layer: WlrLayer.Top
        WlrLayershell.namespace: "duckbar-shortcuts"

        HoverHandler {
            id: barHover
        }

        Column {
            id: contentColumn
            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
                margins: 6
            }
            width: 50
            spacing: 3
            opacity: barHover.hovered ? 1.0 : Math.max(0, Math.min(1, (shortcutConfig.adapter.idleOpacity || 0) / 100))

            Behavior on opacity {
                NumberAnimation { duration: 140 }
            }

            Repeater {
                model: shortcutConfig.adapter.shortcuts || []
                delegate: shortcutEntry
            }
        }
    }
}
