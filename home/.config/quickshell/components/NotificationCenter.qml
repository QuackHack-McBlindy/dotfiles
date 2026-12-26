// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/NotificationCenter.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★


import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Notifications

Item {
    id: root
    property var history: []
    property bool historyReady: false
    property var latest: null
    property int ageTick: 0
    property bool popupHovered: false
    property string soundFile: configFile.adapter.soundFile
    property var excludedApps: configFile.adapter.excludedApps
    property var excludedDesktopEntries: configFile.adapter.excludedDesktopEntries
    property int popupTimeout: configFile.adapter.timeout
    property int historyLimit: configFile.adapter.historyLimit
    FileView {
        id: popupAutoHideConfig
        path: Quickshell.env("HOME") + "/.config/quickshell/media-popup-config.json"
        watchChanges: true
        JsonAdapter {
            property bool autoHide: true
            property int hideDelaySeconds: 2
        }
        onLoadFailed: writeAdapter()
    }

    function timeAgo(timestamp) {
        const seconds = Math.max(0, Math.floor((Date.now() - Number(timestamp)) / 1000))
        if (seconds < 60) return "just now"
        if (seconds < 3600) {
            const minutes = Math.floor(seconds / 60)
            return minutes + " min" + (minutes === 1 ? "" : "s") + " ago"
        }
        if (seconds < 86400) {
            const hours = Math.floor(seconds / 3600)
            return hours + " hour" + (hours === 1 ? "" : "s") + " ago"
        }
        const days = Math.floor(seconds / 86400)
        if (days < 7) return days + " day" + (days === 1 ? "" : "s") + " ago"
        return Qt.formatDateTime(new Date(Number(timestamp)), "yyyy-MM-dd HH:mm")
    }

    function isExcluded(n) {
        return (configFile.adapter.excludeTransient && n.transient)
            || excludedApps.indexOf(n.appName) !== -1
            || excludedDesktopEntries.indexOf(n.desktopEntry) !== -1
    }
    function addToHistory(n) {
        if (isExcluded(n)) return
        const entry = {
            id: n.id, appName: n.appName || "Notification",
            desktopEntry: n.desktopEntry || "", appIcon: n.appIcon || "",
            summary: n.summary || "", body: n.body || "",
            urgency: Number(n.urgency), timestamp: Date.now()
        }
        let next = root.history.slice()
        next.unshift(entry)
        if (next.length > root.historyLimit) next = next.slice(0, root.historyLimit)
        root.history = next
        historyFile.adapter.history = next
        historyFile.writeAdapter()
    }
    function removeHistoryItem(timestamp) {
        const next = root.history.filter(item => item.timestamp !== timestamp)
        root.history = next
        historyFile.adapter.history = next
        historyFile.writeAdapter()
    }
    function clearHistory() {
        root.history = []
        historyFile.adapter.history = []
        historyFile.writeAdapter()
    }
    function openHistory() {
        historyWindow.show()
        historyWindow.raise()
        historyWindow.requestActivate()
    }

    NotificationServer {
        id: notificationServer
        keepOnReload: false
        actionsSupported: false
        bodyMarkupSupported: false
        imageSupported: true
        persistenceSupported: true
        onNotification: notif => {
            notif.tracked = true
            root.latest = notif

            if (root.historyReady) root.addToHistory(notif)
            popupWindow.visible = true
            popupTimer.interval = Math.max(1000, root.popupTimeout)
            if (!root.popupHovered) popupTimer.restart()
            if (root.soundFile.length > 0) {
                soundProcess.running = false
                Qt.callLater(() => soundProcess.running = true)
            }
        }
    }
    Process {
        id: soundProcess
        command: ["mpv", "--no-video", "--really-quiet", "--force-window=no", root.soundFile]
    }

    FileView {
        id: configFile
        path: Quickshell.env("HOME") + "/.config/quickshell/notification-config.json"
        watchChanges: false
        JsonAdapter {
            property string soundFile: "/home/pungkula/dotfiles/modules/themes/sounds/relax.mp3"
            property var excludedApps: []
            property var excludedDesktopEntries: []
            property bool excludeTransient: true
            property int timeout: 9000
            property int historyLimit: 500
            property int popupWidth: 560
            property int popupHeight: 230
            property int popupTop: 48
            property int popupRight: 24
            property int popupRadius: 18
            property int popupPadding: 24
            property int popupSpacing: 12
            property string background: "#1e1e2e"
            property string foreground: "#cdd6f4"
            property string bodyColor: "#bac2de"
            property string appColor: "#89dceb"
            property string mutedColor: "#6c7086"
            property string borderColor: "#554b89b4"
            property string urgentBorderColor: "#f38ba8"
            property int popupAppFontSize: 14
            property int popupTitleFontSize: 24
            property int popupBodyFontSize: 17
            property int popupMetaFontSize: 11
            property int historyWidth: 720
            property int historyHeight: 820
            property int historyMinWidth: 520
            property int historyMinHeight: 420
            property int historyPadding: 22
            property int historySpacing: 14
            property int historyCardSpacing: 9
            property int historyCardPadding: 12
            property int historyCardRadius: 11
            property string historyBackground: "#1e1e2e"
            property string historyForeground: "#cdd6f4"
            property string historyMutedColor: "#6c7086"
            property string historyCardBackground: "#242436"
            property string historyCardBorder: "#38394e"
            property string historyUrgentBorder: "#6b354b"
            property string historySeparatorColor: "#45475a"
            property int historyAppFontSize: 12
            property int historyTitleFontSize: 17
            property int historyBodyFontSize: 13
            property int historyMetaFontSize: 10
        }
        onLoadFailed: writeAdapter()
    }


    FileView {
        id: historyFile
        path: Quickshell.env("HOME") + "/.config/quickshell/notification-history.json"
        watchChanges: false
        JsonAdapter {
            id: historyAdapter
            property var history: []
        }
        onLoaded: {
            root.history = historyAdapter.history || []
            root.historyReady = true
        }
        onLoadFailed: {
            writeAdapter()
            root.historyReady = true
        }
    }

    Process {
        id: historySeedProcess
        running: true
        command: [
            "bash", "-c",
            "mkdir -p \"$HOME/.config/quickshell\" && " +
            "{ [ -f \"$HOME/.config/quickshell/notification-history.json\" ] || " +
            "printf '{\"history\":[]}' > \"$HOME/.config/quickshell/notification-history.json\"; }"
        ]
        stdout: StdioCollector {
            onStreamFinished: console.log("[NotificationCenter] seed stdout:", text)
        }
        stderr: StdioCollector {
            onStreamFinished: console.log("[NotificationCenter] seed stderr:", text)
        }
        onExited: (exitCode, exitStatus) => {
            console.log("[NotificationCenter] seed exited:", exitCode, exitStatus)
            Qt.callLater(() => historyFile.reload())
        }
    }

    Timer {
        interval: 30000
        running: true
        repeat: true
        onTriggered: root.ageTick++
    }

    Timer {
        id: popupTimer
        interval: root.latest && root.latest.expireTimeout > 0
            ? Math.max(4000, root.latest.expireTimeout * 1000) : 9000
        repeat: false
        onTriggered: {
            if (!root.popupHovered) popupWindow.visible = false
        }
    }


    PanelWindow {
        id: popupWindow
        visible: false
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "quack-notification"
        anchors {
            top: true
            right: true
        }
        margins {
            top: configFile.adapter.popupTop
            right: configFile.adapter.popupRight
        }
        width: configFile.adapter.popupWidth
        height: configFile.adapter.popupHeight
        exclusionMode: ExclusionMode.Ignore
        focusable: false
        color: "transparent"
        MouseArea {
            anchors.fill: parent
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            onClicked: mouse => {
                popupTimer.stop()
                popupWindow.visible = false
            }
            z: 10
        }
        Rectangle {
            anchors.fill: parent
            radius: configFile.adapter.popupRadius
            color: configFile.adapter.background
            border.color: root.latest && Number(root.latest.urgency) >= 2
                ? configFile.adapter.urgentBorderColor : configFile.adapter.borderColor
            border.width: 2
            HoverHandler {
                onHoveredChanged: {
                    root.popupHovered = hovered
                    if (hovered) popupTimer.stop()
                    else if (popupWindow.visible) popupTimer.restart()
                }
            }
        }
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: configFile.adapter.popupPadding
            spacing: configFile.adapter.popupSpacing
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: root.latest ? (root.latest.appName || "Notification") : "Notification"
                    color: configFile.adapter.appColor; font.pixelSize: configFile.adapter.popupAppFontSize; font.bold: true
                    Layout.fillWidth: true; elide: Text.ElideRight
                }
             }
            Text {
                Layout.fillWidth: true
                text: root.latest ? (root.latest.summary || "") : ""
                color: configFile.adapter.foreground; font.pixelSize: configFile.adapter.popupTitleFontSize; font.bold: true
                wrapMode: Text.Wrap; maximumLineCount: 2; elide: Text.ElideRight
            }
            Text {
                Layout.fillWidth: true; Layout.fillHeight: true
                text: root.latest ? (root.latest.body || "") : ""
                color: configFile.adapter.bodyColor; font.pixelSize: configFile.adapter.popupBodyFontSize
                wrapMode: Text.Wrap; maximumLineCount: 4; elide: Text.ElideRight
            }
        }
    }


    Window {
        id: historyWindow
        visible: false
        title: "Quack Notification History"
        flags: Qt.Window | Qt.FramelessWindowHint
        x: Math.max(0, (Screen.width - width) / 2)
        y: Math.max(0, (Screen.height - height) / 2)
        width: configFile.adapter.historyWidth
        height: configFile.adapter.historyHeight
        minimumWidth: configFile.adapter.historyMinWidth
        minimumHeight: configFile.adapter.historyMinHeight
        color: "transparent"
        onVisibleChanged: {
            if (visible) {
                raise()
                requestActivate()
                if (popupAutoHideConfig.adapter.autoHide)
                    historyDismissTimer.restart()
            } else {
                historyDismissTimer.stop()
            }
        }
        HoverHandler {
            id: historyWindowHover
            onHoveredChanged: {
                if (hovered) historyDismissTimer.stop()
                else if (historyWindow.visible && popupAutoHideConfig.adapter.autoHide)
                    historyDismissTimer.restart()
            }
        }
        Timer {
            id: historyDismissTimer
            interval: Math.max(0, popupAutoHideConfig.adapter.hideDelaySeconds) * 1000
            repeat: false
            onTriggered: {
                if (popupAutoHideConfig.adapter.autoHide && !historyWindowHover.hovered)
                    historyWindow.visible = false
            }
        }
        Shortcut { sequence: "Escape"; onActivated: historyWindow.visible = false }
        Rectangle {
            anchors.fill: parent
            radius: 16; color: configFile.adapter.historyBackground
            border.color: configFile.adapter.borderColor; border.width: 1
        }
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: configFile.adapter.historyPadding
            spacing: configFile.adapter.historySpacing
            RowLayout {
                Layout.fillWidth: true
                ColumnLayout {
                    Layout.fillWidth: true; spacing: 2
                    Text { text: "Notification history"; color: configFile.adapter.historyForeground; font.pixelSize: configFile.adapter.historyTitleFontSize; font.bold: true }
                    Text { text: root.history.length + " saved notifications"; color: configFile.adapter.historyMutedColor; font.pixelSize: 12 }
                }
                Item { Layout.fillWidth: true }
                Button {
                    enabled: root.history.length > 0
                    flat: true
                    padding: 6
                    onClicked: root.clearHistory()
                    contentItem: Text { text: "🗑"; color: "#f38ba8"; font.pixelSize: 22; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                    background: Rectangle { color: "transparent" }
                }
                Button {
                    flat: true
                    padding: 6
                    onClicked: historyWindow.visible = false
                    contentItem: Text { text: "×"; color: configFile.adapter.historyForeground; font.pixelSize: 28; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                    background: Rectangle { color: "transparent" }
                }
            }
            Rectangle { Layout.fillWidth: true; height: 1; color: configFile.adapter.historySeparatorColor }
            ListView {
                id: historyList
                Layout.fillWidth: true; Layout.fillHeight: true
                clip: true; spacing: configFile.adapter.historyCardSpacing; model: root.history
                delegate: Rectangle {
                    required property var modelData
                    width: historyList.width
                    height: cardColumn.implicitHeight + 24
                    radius: configFile.adapter.historyCardRadius; color: configFile.adapter.historyCardBackground
                    border.color: modelData.urgency >= 2 ? configFile.adapter.historyUrgentBorder : configFile.adapter.historyCardBorder
                    ColumnLayout {
                        id: cardColumn
                        anchors.fill: parent; anchors.margins: configFile.adapter.historyCardPadding; spacing: 5
                        RowLayout {
                            Layout.fillWidth: true
                            Text {
                                text: modelData.appName; color: configFile.adapter.appColor
                                font.pixelSize: configFile.adapter.historyAppFontSize; font.bold: true
                                Layout.fillWidth: true; elide: Text.ElideRight
                            }
                            Text {
                                text: root.ageTick >= 0
                                    ? root.timeAgo(modelData.timestamp) + " · " + Qt.formatDateTime(new Date(modelData.timestamp), "yyyy-MM-dd HH:mm")
                                    : ""
                                color: root.timeAgo(modelData.timestamp) === "just now"
                                    ? "#a6e3a1" : configFile.adapter.historyMutedColor
                                font.pixelSize: configFile.adapter.historyMetaFontSize
                            }
                            Button {
                                Layout.alignment: Qt.AlignRight
                                flat: true
                                padding: 4
                                onClicked: root.removeHistoryItem(modelData.timestamp)
                                contentItem: Text { text: "🗑"; color: "#f38ba8"; font.pixelSize: 17; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                                background: Rectangle { color: "transparent" }
                            }
                        }
                        Text {
                            Layout.fillWidth: true; text: modelData.summary
                            color: configFile.adapter.historyForeground; font.pixelSize: configFile.adapter.historyTitleFontSize; font.bold: true
                            wrapMode: Text.Wrap
                        }
                        Text {
                            Layout.fillWidth: true; text: modelData.body
                            color: configFile.adapter.bodyColor; font.pixelSize: configFile.adapter.historyBodyFontSize
                            wrapMode: Text.Wrap; textFormat: Text.PlainText
                        }
                    }
                }
                ScrollBar.vertical: ScrollBar {}
                Text {
                    anchors.centerIn: parent
                    visible: root.history.length === 0
                    text: "No notifications saved yet"
                    color: configFile.adapter.historyMutedColor; font.pixelSize: 15
                }
            }
        }
    }
}
