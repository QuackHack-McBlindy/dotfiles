// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/CalendarControl.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Item {
    id: root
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
        scale: 1.0
        Behavior on scale { NumberAnimation { duration: 110 } }
        Behavior on color { ColorAnimation { duration: 110 } }
    }

    MouseArea {
        id: calendarMouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor
        onClicked: (mouse) => mouse.button === Qt.RightButton ? calendarMenu.open() : calendarPopup.open()
    }

    Popup {
        id: calendarPopup
        parent: root
        popupType: Popup.Window
        x: root.width - width
        y: root.height + 6
        width: 280
        height: 300
        padding: 12
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
        background: Rectangle {
            radius: 9
            color: "#242436"
            border.color: "#4935d875"
            border.width: 1
        }
        ColumnLayout {
            anchors.fill: parent
            spacing: 8
            RowLayout {
                Layout.fillWidth: true
                Button {
                    text: "‹"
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
                    text: "›"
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
                onClicked: { calendarPopup.close(); openCalendar.running = true }
            }
        }
    }

    Popup {
        id: calendarMenu
        parent: root
        x: root.width - width
        y: root.height + 6
        width: 190
        height: 142
        padding: 8
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
        background: Rectangle {
            radius: 9
            color: "#242436"
            border.color: "#4935d875"
        }
        ColumnLayout {
            anchors.fill: parent
            spacing: 4
            Text { text: "Calendar"; color: root.accent; font.pixelSize: 12; Layout.leftMargin: 7 }
            Button {
                text: "Open calendar"
                Layout.fillWidth: true
                onClicked: { calendarMenu.close(); openCalendar.running = true }
            }
            Button {
                text: "Import .ics…"
                Layout.fillWidth: true
                onClicked: { calendarMenu.close(); importIcs.running = true }
            }
            Button {
                text: "Open ICS folder"
                Layout.fillWidth: true
                onClicked: { calendarMenu.close(); openIcsFolder.running = true }
            }
        }
    }
}
