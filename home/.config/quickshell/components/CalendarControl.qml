// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/CalendarControl.qml
// Calendar controls use native Qt Quick Window toplevels, managed by Hyprland.
// ★ ─────────────────────────────────────────────────────────────────────── ★

import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Item {
    id: root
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

    scale: calendarMouse.containsMouse ? 1.08 : 1.0
    Behavior on scale { NumberAnimation { duration: 110 } }
    property color foreground: "#cdd6f4"
    property color accent: "#89dceb"
    property date displayedMonth: new Date()
    property date selectedDate: new Date()
    implicitWidth: label.implicitWidth + 14
    implicitHeight: 28

    Process { id: openCalendar; command: ["gnome-calendar"] }
    Process { id: importIcs; command: ["sh", "-lc", "bash \"$HOME/.config/quickshell/scripts/calendar-ics-manager\" import"] }
    Process { id: openIcsFolder; command: ["sh", "-lc", "bash \"$HOME/.config/quickshell/scripts/calendar-ics-manager\" folder"] }

    function positionWindow(window) {
        const point = root.mapToGlobal(Qt.point(root.width - window.width, root.height + 6))
        window.x = point.x
        window.y = point.y
        window.visible = true
        window.requestActivate()
    }

    Rectangle {
        anchors.fill: parent
        radius: 4
        color: calendarMouse.containsMouse ? "#3a89b4fa" : "transparent"
        z: -1
        Behavior on color { ColorAnimation { duration: 110 } }
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: "󰃭"
        color: calendarMouse.containsMouse ? "#ffffff" : root.accent
        font.pixelSize: 16
        Behavior on color { ColorAnimation { duration: 110 } }
    }

    MouseArea {
        id: calendarMouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor
        onClicked: (mouse) => mouse.button === Qt.RightButton
            ? root.positionWindow(calendarMenu)
            : root.positionWindow(calendarPopup)
    }

    Window {
        id: calendarPopup
        visible: false
        title: "Quack Calendar"
        flags: Qt.FramelessWindowHint
        width: 280
        height: 300
        color: "transparent"
        onVisibleChanged: {
            if (visible && popupAutoHideConfig.adapter.autoHide)
                calendarPopupDismissTimer.restart()
            else
                calendarPopupDismissTimer.stop()
        }
        HoverHandler {
            id: calendarPopupHover
            onHoveredChanged: {
                if (hovered) calendarPopupDismissTimer.stop()
                else if (calendarPopup.visible && popupAutoHideConfig.adapter.autoHide)
                    calendarPopupDismissTimer.restart()
            }
        }
        Timer {
            id: calendarPopupDismissTimer
            interval: Math.max(0, popupAutoHideConfig.adapter.hideDelaySeconds) * 1000
            repeat: false
            onTriggered: {
                if (popupAutoHideConfig.adapter.autoHide && !calendarPopupHover.hovered)
                    calendarPopup.visible = false
            }
        }

        Shortcut { sequence: "Escape"; onActivated: calendarPopup.visible = false }

        Rectangle {
            anchors.fill: parent
            radius: 9
            color: "#242436"
            border.color: "#4935d875"
            border.width: 1
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 12
            spacing: 8

            RowLayout {
                Layout.fillWidth: true
                Button {
                    id: previousMonthButton
                    text: "‹"
                    flat: true
                    background: Rectangle {
                        radius: 4
                        color: previousMonthButton.hovered ? "#3a89b4fa" : "transparent"
                    }
                    contentItem: Text {
                        text: previousMonthButton.text
                        color: root.foreground
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    onClicked: root.displayedMonth = new Date(root.displayedMonth.getFullYear(), root.displayedMonth.getMonth() - 1, 1)
                }
                Text {
                    Layout.fillWidth: true
                    text: Qt.formatDate(root.displayedMonth, "MMMM yyyy")
                    color: root.accent
                    font.pixelSize: 14
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                }
                Button {
                    id: nextMonthButton
                    text: "›"
                    flat: true
                    background: Rectangle {
                        radius: 4
                        color: nextMonthButton.hovered ? "#3a89b4fa" : "transparent"
                    }
                    contentItem: Text {
                        text: nextMonthButton.text
                        color: root.foreground
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    onClicked: root.displayedMonth = new Date(root.displayedMonth.getFullYear(), root.displayedMonth.getMonth() + 1, 1)
                }
            }
            MonthGrid {
                id: monthGrid
                Layout.fillWidth: true
                Layout.fillHeight: true
                month: root.displayedMonth.getMonth()
                year: root.displayedMonth.getFullYear()
                locale: Qt.locale()
                onClicked: date => root.selectedDate = date
                delegate: Text {
                    required property var model
                    text: model.day
                    color: model.month === monthGrid.month ? root.foreground : "#62647a"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font.pixelSize: 12
                }
            }
            Text {
                Layout.fillWidth: true
                text: "Selected: " + Qt.formatDate(root.selectedDate, Qt.locale(), Locale.ShortFormat)
                color: root.foreground
                font.pixelSize: 11
                horizontalAlignment: Text.AlignHCenter
            }
            Button {
                text: "Open calendar app"
                Layout.fillWidth: true
                onClicked: { calendarPopup.visible = false; openCalendar.running = true }
            }
        }
    }

    Window {
        id: calendarMenu
        visible: false
        title: "Quack Calendar Menu"
        flags: Qt.FramelessWindowHint
        width: 190
        height: 142
        color: "transparent"
        onVisibleChanged: {
            if (visible && popupAutoHideConfig.adapter.autoHide)
                calendarMenuDismissTimer.restart()
            else
                calendarMenuDismissTimer.stop()
        }
        HoverHandler {
            id: calendarMenuHover
            onHoveredChanged: {
                if (hovered) calendarMenuDismissTimer.stop()
                else if (calendarMenu.visible && popupAutoHideConfig.adapter.autoHide)
                    calendarMenuDismissTimer.restart()
            }
        }
        Timer {
            id: calendarMenuDismissTimer
            interval: Math.max(0, popupAutoHideConfig.adapter.hideDelaySeconds) * 1000
            repeat: false
            onTriggered: {
                if (popupAutoHideConfig.adapter.autoHide && !calendarMenuHover.hovered)
                    calendarMenu.visible = false
            }
        }

        Shortcut { sequence: "Escape"; onActivated: calendarMenu.visible = false }

        Rectangle {
            anchors.fill: parent
            radius: 9
            color: "#242436"
            border.color: "#4935d875"
        }
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 8
            spacing: 4
            Text { text: "Calendar"; color: root.accent; font.pixelSize: 12; Layout.leftMargin: 7 }
            Button {
                text: "Open calendar"
                Layout.fillWidth: true
                onClicked: { calendarMenu.visible = false; openCalendar.running = true }
            }
            Button {
                text: "Import .ics…"
                Layout.fillWidth: true
                onClicked: { calendarMenu.visible = false; importIcs.running = true }
            }
            Button {
                text: "Open ICS folder"
                Layout.fillWidth: true
                onClicked: { calendarMenu.visible = false; openIcsFolder.running = true }
            }
        }
    }
}
