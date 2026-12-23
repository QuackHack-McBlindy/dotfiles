// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/TransportWindow.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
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
    visible: false
    title: "Quack TrafikLab"
    flags: Qt.FramelessWindowHint
    width: 440
    height: 280
    minimumWidth: 360
    minimumHeight: 240
    color: "transparent"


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
    onVisibleChanged: {
        if (visible && popupAutoHideConfig.adapter.autoHide)
            transportDismissTimer.restart()
        else
            transportDismissTimer.stop()
    }
    HoverHandler {
        id: transportWindowHover
        onHoveredChanged: {
            if (hovered) transportDismissTimer.stop()
            else if (root.visible && popupAutoHideConfig.adapter.autoHide)
                transportDismissTimer.restart()
        }
    }
    Timer {
        id: transportDismissTimer
        interval: Math.max(0, popupAutoHideConfig.adapter.hideDelaySeconds) * 1000
        repeat: false
        onTriggered: {
            if (popupAutoHideConfig.adapter.autoHide && !transportWindowHover.hovered)
                root.visible = false
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: 16
        color: "#1e1e2e"
        border.color: "#554b89b4"
        border.width: 1
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 22
        spacing: 10

        Text {
            text: "Från:"
            color: "#cdd6f4"
            font.pixelSize: 15
            font.bold: true
        }

        TextField {
            id: fromInput
            Layout.fillWidth: true
            placeholderText: "Ange startpunkt"
            color: "#cdd6f4"
            placeholderTextColor: "#6c7086"
            font.pixelSize: 14
            selectByMouse: true
            background: Rectangle {
                radius: 8
                color: "#313244"
                border.color: fromInput.activeFocus ? "#89dceb" : "#45475a"
                border.width: 1
            }
        }

        Text {
            text: "Till:"
            color: "#cdd6f4"
            font.pixelSize: 15
            font.bold: true
        }

        TextField {
            id: toInput
            Layout.fillWidth: true
            placeholderText: "Ange destination"
            color: "#cdd6f4"
            placeholderTextColor: "#6c7086"
            font.pixelSize: 14
            selectByMouse: true
            background: Rectangle {
                radius: 8
                color: "#313244"
                border.color: toInput.activeFocus ? "#89dceb" : "#45475a"
                border.width: 1
            }
        }

        Item { Layout.fillHeight: true }
    }

    Shortcut {
        sequence: "Escape"
        onActivated: root.visible = false
    }
}
