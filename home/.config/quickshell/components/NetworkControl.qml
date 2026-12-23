// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/NetworkControl.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★

import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Item {
    id: root
    scale: networkMouse.containsMouse ? 1.08 : 1.0
    Behavior on scale { NumberAnimation { duration: 110 } }

    property color foreground: "#cdd6f4"
    property color accent: "#89dceb"
    property color background: "#242436"
    property color surface: "#313244"
    property color muted: "#6c7086"
    property string currentConnection: "Checking connection…"
    property string indicatorLabel: "󰤭 Offline"
    property string wifiState: "unknown"
    property var accessPoints: []
    property string selectedSsid: ""
    property string connectionMessage: ""
    property string pendingConnectionRequest: ""
    property var connectionResult: null

    implicitWidth: networkLabel.implicitWidth
    implicitHeight: networkLabel.implicitHeight

    function refresh() {
        wifiStateProcess.running = true
        connectionProcess.running = true
        wifiListProcess.running = true
    }

    function connectSelectedNetwork() {
        if (!selectedSsid) {
            connectionMessage = "Select a Wi-Fi network first."
            return
        }
        if (wifiState !== "enabled") {
            connectionMessage = "Turn Wi-Fi on before connecting."
            return
        }
        const selected = accessPoints.find(ap => ap.ssid === selectedSsid)
        if (!selected) {
            connectionMessage = "Network not in the latest scan. Refresh and select it again."
            return
        }
        if (selected.security && passwordField.text.length === 0) {
            connectionMessage = "Enter the password for " + selectedSsid + "."
            passwordField.forceActiveFocus()
            return
        }
        connectionResult = null
        connectionMessage = "Connecting to " + selectedSsid + "…"
        pendingConnectionRequest = JSON.stringify({
            ssid: selectedSsid,
            password: passwordField.text
        }) + "\n"
        connectProcess.running = true
    }

    Process {
        id: wifiStateProcess
        command: ["nmcli", "-t", "-f", "WIFI", "radio"]
        stdout: StdioCollector {
            onStreamFinished: root.wifiState = text.trim() === "enabled" ? "enabled" : "disabled"
        }
    }

    Process {
        id: connectionProcess
        command: ["nmcli", "-t", "-f", "TYPE,STATE,CONNECTION", "device", "status"]
        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.trim().split("\n").filter(line => line.length > 0)
                const active = lines.find(line => line.startsWith("wifi:connected:") || line.startsWith("ethernet:connected:"))
                if (!active) {
                    root.currentConnection = "Not connected"
                    root.indicatorLabel = "󰤭 Offline"
                } else if (active.startsWith("wifi:")) {
                    root.currentConnection = active.split(":").slice(2).join(":")
                    root.indicatorLabel = "󰤨 " + root.currentConnection
                } else {
                    root.currentConnection = active.split(":").slice(2).join(":")
                    root.indicatorLabel = "󰈀 Ethernet"
                }
            }
        }
    }

    Process {
        id: wifiListProcess
        command: ["nmcli", "-t", "--escape", "no", "-f", "SSID,SIGNAL,SECURITY", "device", "wifi", "list"]
        stdout: StdioCollector {
            onStreamFinished: {
                const rows = []
                const seen = new Set()
                for (const line of text.trim().split("\n")) {
                    if (!line) continue
                    const parts = line.split(":")
                    const ssid = parts[0]
                    if (!ssid || seen.has(ssid)) continue
                    seen.add(ssid)
                    rows.push({ ssid: ssid, signal: Number(parts[1] || 0), security: parts.slice(2).join(":") })
                }
                rows.sort((a, b) => b.signal - a.signal)
                root.accessPoints = rows
            }
        }
    }

    Process {
        id: wifiToggleProcess
        command: ["nmcli", "radio", "wifi", root.wifiState === "enabled" ? "off" : "on"]
        onExited: root.refresh()
    }

    Process {
        id: connectProcess
        command: ["python3", Quickshell.shellDir + "/scripts/connect-wifi.py"]
        onStarted: connectProcess.write(root.pendingConnectionRequest)
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    root.connectionResult = JSON.parse(text.trim())
                } catch (error) {
                    root.connectionResult = null
                }
            }
        }
        onExited: (exitCode, exitStatus) => {
            const response = root.connectionResult
            if (response && response.ok === true) {
                root.connectionMessage = "Connected."
                passwordField.text = ""
            } else {
                root.connectionMessage = response && typeof response.message === "string"
                    ? response.message
                    : "Connection failed. Check network permissions and try again."
            }
            root.pendingConnectionRequest = ""
            root.connectionResult = null
            root.refresh()
        }
    }

    Process {
        id: settingsProcess
        command: ["nm-connection-editor"]
    }

    Timer {
        interval: 15000
        repeat: true
        running: true
        onTriggered: if (networkPopup.visible) root.refresh()
    }

    Rectangle {
        anchors.fill: parent
        radius: 4
        color: networkMouse.containsMouse ? "#3a89b4fa" : "transparent"
        z: -1
        Behavior on color { ColorAnimation { duration: 110 } }
    }

    Text {
        id: networkLabel
        anchors.centerIn: parent
        text: root.indicatorLabel
        color: networkMouse.containsMouse ? "#ffffff" : root.foreground
        font.pixelSize: 12
        scale: 1.0
        leftPadding: 5
        rightPadding: 5
        Behavior on scale { NumberAnimation { duration: 110 } }
        Behavior on color { ColorAnimation { duration: 110 } }
        elide: Text.ElideRight
    }

    MouseArea {
        id: networkMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            root.refresh()
            const point = root.mapToGlobal(Qt.point(root.width - networkPopup.width, root.height + 6))
            networkPopup.x = point.x
            networkPopup.y = point.y
            networkPopup.visible = true
            networkPopup.requestActivate()
        }
    }

    Window {
        id: networkPopup
        visible: false
        title: "Quack Network"
        flags: Qt.FramelessWindowHint
        width: 330
        height: 440
        color: "transparent"

        Shortcut { sequence: "Escape"; onActivated: networkPopup.visible = false }

        Rectangle {
            anchors.fill: parent
            radius: 10
            color: root.background
            border.color: "#4935d875"
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 14
            spacing: 10

            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Network & Wi-Fi"
                    color: root.accent
                    font.pixelSize: 15
                    font.bold: true
                    Layout.fillWidth: true
                }
                Button {
                    text: "↻"
                    Layout.preferredWidth: 32
                    Layout.preferredHeight: 30
                    padding: 0
                    font.pixelSize: 17
                    onClicked: root.refresh()
                    background: Rectangle {
                        radius: 6
                        color: parent.down ? "#45475a" : "transparent"
                    }
                    contentItem: Text {
                        text: parent.text
                        color: root.accent
                        font: parent.font
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 58
                radius: 7
                color: root.surface
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 3
                        Text { text: "Wi-Fi"; color: root.foreground; font.pixelSize: 13; font.bold: true }
                        Text {
                            text: root.wifiState === "enabled" ? "On · " + root.currentConnection : "Off"
                            color: root.muted
                            font.pixelSize: 11
                        }
                    }
                    Row {
                        spacing: 0
                        width: 84
                        height: 30
                        Layout.preferredWidth: 84
                        Layout.minimumWidth: 84
                        Layout.maximumWidth: 84
                        Layout.alignment: Qt.AlignRight
                        Rectangle {
                            width: 42
                            height: 30
                            radius: 5
                            color: root.wifiState === "disabled" ? "#e64553" : root.surface
                            border.color: root.wifiState === "disabled" ? "#e64553" : "#585b70"
                            Text {
                                anchors.centerIn: parent
                                text: "OFF"
                                color: root.wifiState === "disabled" ? "#ffffff" : root.muted
                                font.pixelSize: 10
                                font.bold: true
                            }
                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: if (root.wifiState !== "disabled") wifiToggleProcess.running = true
                            }
                        }
                        Rectangle {
                            width: 42
                            height: 30
                            radius: 5
                            color: root.wifiState === "enabled" ? "#40a02b" : root.surface
                            border.color: root.wifiState === "enabled" ? "#40a02b" : "#585b70"
                            Text {
                                anchors.centerIn: parent
                                text: "ON"
                                color: root.wifiState === "enabled" ? "#ffffff" : root.muted
                                font.pixelSize: 10
                                font.bold: true
                            }
                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: if (root.wifiState !== "enabled") wifiToggleProcess.running = true
                            }
                        }
                    }
                }
            }

            Text {
                text: "AVAILABLE NETWORKS"
                color: root.muted
                font.pixelSize: 10
                font.bold: true
            }

            ScrollView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                ColumnLayout {
                    width: networkPopup.width - 30
                    spacing: 4
                    Repeater {
                        model: root.accessPoints
                        delegate: Rectangle {
                            required property var modelData
                            Layout.fillWidth: true
                            implicitHeight: 48
                            radius: 6
                            color: root.selectedSsid === modelData.ssid ? "#3a89dceb" : (apMouse.containsMouse ? "#263a89b4" : "transparent")
                            border.color: root.selectedSsid === modelData.ssid ? root.accent : "transparent"
                            border.width: root.selectedSsid === modelData.ssid ? 1 : 0
                            RowLayout {
                                anchors.fill: parent
                                anchors.leftMargin: 8
                                anchors.rightMargin: 8
                                spacing: 8
                                Text {
                                    text: modelData.security ? "󰌾" : "󰤨"
                                    color: root.accent
                                    font.pixelSize: 15
                                }
                                ColumnLayout {
                                    Layout.fillWidth: true
                                    spacing: 2
                                    Text {
                                        text: modelData.ssid
                                        color: root.foreground
                                        font.pixelSize: 12
                                        elide: Text.ElideRight
                                        Layout.fillWidth: true
                                    }
                                    Text {
                                        text: modelData.signal + "% · " + (modelData.security || "Open")
                                        color: root.muted
                                        font.pixelSize: 10
                                    }
                                }
                                Text { text: "Connect"; color: root.accent; font.pixelSize: 10 }
                            }
                            MouseArea {
                                id: apMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    root.selectedSsid = modelData.ssid
                                    if (modelData.security)
                                        passwordField.forceActiveFocus()
                                }
                            }
                        }
                    }
                    Text {
                        visible: root.accessPoints.length === 0
                        text: root.wifiState === "enabled" ? "No networks found. Try refresh." : "Turn Wi-Fi on to scan."
                        color: root.muted
                        font.pixelSize: 11
                        Layout.fillWidth: true
                        wrapMode: Text.Wrap
                    }
                }
            }

            TextField {
                id: passwordField
                Layout.fillWidth: true
                placeholderText: "Wi-Fi password (if needed)"
                echoMode: TextInput.Password
                color: root.foreground
                enabled: true
                selectByMouse: true
                activeFocusOnTab: true
                onAccepted: root.connectSelectedNetwork()
                background: Rectangle {
                    radius: 5
                    color: root.surface
                    border.color: passwordField.activeFocus ? root.accent : "#45475a"
                    border.width: passwordField.activeFocus ? 1 : 0
                }
            }

            Text {
                visible: root.connectionMessage.length > 0
                text: root.connectionMessage
                color: root.connectionMessage.startsWith("Connected") ? "#a6e3a1" : (root.connectionMessage.startsWith("Connecting") ? root.accent : "#f38ba8")
                font.pixelSize: 10
                Layout.fillWidth: true
                wrapMode: Text.Wrap
            }

            Button {
                text: "Connect"
                Layout.fillWidth: true
                enabled: !connectProcess.running
                onClicked: root.connectSelectedNetwork()
            }
        }
    }

    Component.onCompleted: root.refresh()
}
