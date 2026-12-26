// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/modules/WLogout.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★



import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import "../components"

Variants {
    id: root

    property bool shown: false
    signal closeRequested()
    default property list<LogoutButton> buttons
    property color backgroundColor: "#cc0c0c0c"

    model: Quickshell.screens

    delegate: PanelWindow {
        id: w
        required property var modelData
        screen: modelData

        visible: root.shown

        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: root.shown
            ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

        color: "transparent"

        contentItem {
            focus: true
            Keys.onPressed: event => {
                if (event.key === Qt.Key_Escape) {
                    root.closeRequested()
                    event.accepted = true
                    return
                }
                for (let i = 0; i < root.buttons.length; i++) {
                    const button = root.buttons[i]
                    if (button.keybind && event.key === button.keybind) {
                        button.exec()
                        root.closeRequested()
                        event.accepted = true
                        return
                    }
                }
            }
        }

        anchors {
            top: true
            left: true
            bottom: true
            right: true
        }

        Rectangle {
            anchors.fill: parent
            color: root.backgroundColor

            MouseArea {
                anchors.fill: parent
                z: -1
                onClicked: root.closeRequested()
            }

            GridLayout {
                anchors.centerIn: parent
                width: Math.min(parent.width * 0.75, 1200)
                height: Math.min(parent.height * 0.75, 900)
                columns: 3
                columnSpacing: 16
                rowSpacing: 16

                Repeater {
                    model: root.buttons

                    delegate: Rectangle {
                        id: buttonRect
                        required property var modelData

                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.minimumWidth: 160
                        Layout.minimumHeight: 160

                        radius: 16
                        color: modelData.buttonColor
                        border.color: ma.containsMouse ? "#ffffff" : "transparent"
                        border.width: ma.containsMouse ? 2 : 0
                        scale: ma.containsMouse ? 1.05 : 1.0

                        Behavior on scale { NumberAnimation { duration: 110 } }
                        Behavior on border.width { NumberAnimation { duration: 110 } }

                        MouseArea {
                            id: ma
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                modelData.exec()
                                root.closeRequested()
                            }
                        }

                        Column {
                            anchors.centerIn: parent
                            spacing: 18

                            Image {
                                anchors.horizontalCenter: parent.horizontalCenter
                                source: Quickshell.shellPath("icons/" + modelData.icon + ".png")
                                sourceSize.width: 128
                                sourceSize.height: 128
                                fillMode: Image.PreserveAspectFit
                                smooth: true
                                mipmap: true
                            }

                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: modelData.text
                                color: "#000000"
                                font.pixelSize: 28
                                font.bold: true
                                font.family: "sans-serif"
                            }
                        }
                    }
                }
            }
        }
    }
}
