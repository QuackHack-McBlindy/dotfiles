// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/SearchResults.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★



import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Window {
    id: root
    visible: query.length > 0
    title: "Quack Search"
    flags: Qt.FramelessWindowHint
    width: 460
    height: 390
    minimumWidth: 340
    minimumHeight: 180
    color: "transparent"

    property string query: ""
    property Item anchorItem: null
    property int selectedIndex: 0
    property var results: []
    property bool searching: false

    signal openRequested(string path)

    function openSelected() {
        if (results.length > 0 && selectedIndex >= 0 && selectedIndex < results.length)
            openRequested(results[selectedIndex])
    }

    onQueryChanged: {
        selectedIndex = 0
        if (query.length === 0) {
            results = []
            searching = false
        } else {
            searching = true
            searchDebounce.restart()
        }
    }

    Timer {
        id: searchDebounce
        interval: 120
        repeat: false
        onTriggered: {
            searchProcess.running = false
            Qt.callLater(() => searchProcess.running = true)
        }
    }

    Process {
        id: searchProcess
        command: [
            "sh", "-lc",
            "fd --type f --hidden --exclude .git --exclude node_modules --exclude .cache --absolute-path --max-depth 6 . \"$HOME\" 2>/dev/null | fzf --filter \"$1\" | head -n 12",
            "duckbar-search", root.query
        ]
        stdout: StdioCollector {
            onStreamFinished: {
                root.results = text.trim().length > 0 ? text.trim().split("\n") : []
                root.selectedIndex = Math.min(root.selectedIndex, Math.max(0, root.results.length - 1))
                root.searching = false
            }
        }
    }

    x: root.anchorItem ? root.anchorItem.mapToGlobal(Qt.point(0, root.anchorItem.height + 7)).x : 0
    y: root.anchorItem ? root.anchorItem.mapToGlobal(Qt.point(0, root.anchorItem.height + 7)).y : 0

    Rectangle {
        anchors.fill: parent
        radius: 16
        color: "#1e1e2e"
        border.color: "#554b89b4"
        border.width: 1
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 10

        RowLayout {
            Layout.fillWidth: true
            Text {
                text: "Search results"
                color: "#cdd6f4"
                font.pixelSize: 16
                font.bold: true
            }
            Item { Layout.fillWidth: true }
            Text {
                text: root.results.length + (root.results.length === 1 ? " result" : " results")
                color: "#6c7086"
                font.pixelSize: 11
            }
        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: "#45475a"
        }

        ListView {
            id: resultList
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 5
            model: root.results
            currentIndex: root.selectedIndex

            delegate: Rectangle {
                required property string modelData
                required property int index
                width: resultList.width
                height: 52
                radius: 9
                color: index === root.selectedIndex ? "#35384d" : resultMouse.containsMouse ? "#303246" : "#242436"
                border.color: index === root.selectedIndex ? "#89dceb" : "#38394e"
                border.width: index === root.selectedIndex ? 1 : 0

                Column {
                    anchors.fill: parent
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 3
                    Text {
                        width: parent.width
                        text: modelData.split("/").pop()
                        color: "#cdd6f4"
                        font.pixelSize: 13
                        font.bold: true
                        elide: Text.ElideRight
                    }
                    Text {
                        width: parent.width
                        text: modelData.substring(0, Math.max(0, modelData.lastIndexOf("/")))
                        color: "#6c7086"
                        font.pixelSize: 10
                        elide: Text.ElideMiddle
                    }
                }

                MouseArea {
                    id: resultMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onEntered: root.selectedIndex = index
                    onClicked: root.openRequested(modelData)
                }
            }

            ScrollBar.vertical: ScrollBar {}
        }

        Text {
            Layout.fillWidth: true
            visible: root.searching
            text: "Searching…"
            color: "#6c7086"
            font.pixelSize: 11
        }
        Text {
            Layout.fillWidth: true
            Layout.fillHeight: true
            visible: !root.searching && root.query.length > 0 && root.results.length === 0
            text: "No matching files"
            color: "#6c7086"
            font.pixelSize: 13
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }
    }
}
