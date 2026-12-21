// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/WeatherControl.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Item {
    id: root

    scale: weatherMouse.containsMouse ? 1.08 : 1.0
    Behavior on scale { NumberAnimation { duration: 110 } }

    property color foreground: "#cdd6f4"
    property color accent: "#89dceb"
    property color muted: "#a6adc8"
    property color surface: "#313244"
    property string summary: "Weather unavailable"
    property string symbol: "󰖐"
    property string cityName: "Umeå"
    property string currentTemp: "--"
    property string feelsLike: "--"
    property string description: "Loading weather…"
    property string humidity: "--"
    property string wind: "--"
    property string sunrise: "--:--"
    property string sunset: "--:--"
    property var forecast: []

    implicitWidth: label.implicitWidth + 12
    implicitHeight: 28

    readonly property real weekMin: forecast.length
        ? Math.min.apply(Math, forecast.map(day => Number(day.min)))
        : -10
    readonly property real weekMax: forecast.length
        ? Math.max.apply(Math, forecast.map(day => Number(day.max)))
        : 10

    function iconForCode(code) {
        const c = Number(code)
        if (c === 113) return "󰖙"
        if (c === 116) return "󰖕"
        if (c === 119 || c === 122) return "󰖐"
        if (c === 143 || c === 248 || c === 260) return "󰖑"
        if ([176, 263, 266, 293, 296, 299, 302, 305, 308, 353, 356, 359].includes(c)) return "󰖗"
        if ([179, 182, 185, 281, 284, 311, 314, 317, 320, 323, 326, 329, 332, 335, 338, 350, 362, 365, 368, 371, 374, 377].includes(c)) return "󰖘"
        if ([200, 386, 389, 392, 395].includes(c)) return "󰖓"
        return "󰖐"
    }

    function applyWeather(payload) {
        const current = payload.current_condition && payload.current_condition[0]
        const days = payload.weather || []
        if (!current || days.length === 0)
            throw new Error("Weather response is incomplete")

        const area = payload.nearest_area && payload.nearest_area[0]
        const areaName = area && area.areaName && area.areaName[0]
        if (areaName && areaName.value)
            cityName = areaName.value

        currentTemp = current.temp_C || "--"
        feelsLike = current.FeelsLikeC || currentTemp
        humidity = current.humidity || "--"
        wind = current.windspeedKmph || "--"
        description = current.weatherDesc && current.weatherDesc[0]
            ? current.weatherDesc[0].value
            : "Current conditions"
        symbol = iconForCode(current.weatherCode)
        summary = cityName + " · " + currentTemp + "°C · " + description

        const astronomy = days[0].astronomy && days[0].astronomy[0]
        sunrise = astronomy ? (astronomy.sunrise || "--:--") : "--:--"
        sunset = astronomy ? (astronomy.sunset || "--:--") : "--:--"

        forecast = days.slice(0, 5).map(day => {
            const midday = day.hourly && day.hourly.length
                ? day.hourly[Math.min(4, day.hourly.length - 1)]
                : null
            return {
                date: day.date,
                day: day.date === Qt.formatDate(new Date(), "yyyy-MM-dd")
                    ? "Today"
                    : Qt.formatDate(new Date(day.date + "T12:00:00"), "ddd"),
                min: day.mintempC || "0",
                max: day.maxtempC || "0",
                icon: iconForCode(midday ? midday.weatherCode : 113)
            }
        })
    }

    Process {
        id: weatherProcess
        command: ["sh", "-lc", "curl -fsS --max-time 10 'https://wttr.in/Umea?format=j1' 2>/dev/null"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    const payload = JSON.parse(text.trim())
                    root.applyWeather(payload)
                } catch (error) {
                    root.summary = "Weather unavailable"
                    root.description = "Could not load forecast"
                    root.symbol = "󰖐"
                }
            }
        }
    }

    Timer {
        interval: 900000
        repeat: true
        running: true
        onTriggered: weatherProcess.running = true
    }

    Rectangle {
        anchors.fill: parent
        radius: 4
        color: weatherMouse.containsMouse ? "#3a89b4fa" : "transparent"
        z: -1
        Behavior on color { ColorAnimation { duration: 110 } }
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: root.symbol + (root.currentTemp !== "--" ? " " + root.currentTemp + "°" : "")
        color: weatherMouse.containsMouse ? "#ffffff" : root.accent
        font.pixelSize: 12
        font.family: "JetBrainsMono Nerd Font"
        Behavior on color { ColorAnimation { duration: 110 } }
    }

    MouseArea {
        id: weatherMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: weatherPopup.open()
    }

    Popup {
        id: weatherPopup
        parent: root
        popupType: Popup.Window
        x: root.width - width
        y: root.height + 6
        width: 304
        height: 548
        padding: 0
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

        background: Rectangle {
            radius: 18
            color: "#e61e1e2e"
            border.color: "#554b89b4"
            border.width: 1
        }

        contentItem: ColumnLayout {
            anchors.fill: parent
            anchors.margins: 18
            spacing: 12

            // Location and local clock
            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Text {
                    text: root.cityName
                    color: root.muted
                    font.pixelSize: 13
                    font.bold: true
                    font.family: "sans-serif"
                }
                Item { Layout.fillWidth: true }
                Text {
                    text: Qt.formatDateTime(new Date(), "HH:mm")
                    color: "#7f849c"
                    font.pixelSize: 12
                    font.family: "sans-serif"
                }
            }

            // Current conditions
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2

                Text {
                    text: root.symbol
                    color: "#f9e2af"
                    font.pixelSize: 64
                    font.family: "JetBrainsMono Nerd Font"
                    Layout.alignment: Qt.AlignHCenter
                }

                RowLayout {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 2

                    Text {
                        text: root.feelsLike
                        color: root.foreground
                        font.pixelSize: 50
                        font.bold: true
                        font.family: "sans-serif"
                    }
                    Text {
                        text: "°"
                        color: root.accent
                        font.pixelSize: 22
                        font.bold: true
                        Layout.alignment: Qt.AlignTop
                        Layout.topMargin: 7
                    }
                }

                Text {
                    text: "Feels like"
                    color: "#7f849c"
                    font.pixelSize: 11
                    Layout.alignment: Qt.AlignHCenter
                }
                Text {
                    text: root.currentTemp + "°C  ·  " + root.description
                    color: root.muted
                    font.pixelSize: 13
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    Layout.fillWidth: true
                    wrapMode: Text.Wrap
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#45475a"
            }

            // Weather details
            GridLayout {
                Layout.fillWidth: true
                columns: 2
                rowSpacing: 8
                columnSpacing: 8

                WeatherStatTile {
                    icon: ""
                    title: "Humidity"
                    value: root.humidity + "%"
                    tint: "#89dceb"
                }
                WeatherStatTile {
                    icon: "󰖝"
                    title: "Wind"
                    value: root.wind + " km/h"
                    tint: "#a6e3a1"
                }
                WeatherStatTile {
                    icon: ""
                    title: "Sunrise"
                    value: root.sunrise
                    tint: "#f9e2af"
                }
                WeatherStatTile {
                    icon: ""
                    title: "Sunset"
                    value: root.sunset
                    tint: "#fab387"
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#45475a"
            }

            Text {
                text: root.forecast.length > 0 ? root.forecast.length + "-DAY FORECAST" : "FORECAST"
                color: root.muted
                font.pixelSize: 11
                font.bold: true
                font.letterSpacing: 1
                font.family: "sans-serif"
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 5

                Repeater {
                    model: root.forecast

                    delegate: RowLayout {
                        required property var modelData
                        required property int index
                        Layout.fillWidth: true
                        Layout.preferredHeight: 34
                        spacing: 8

                        Text {
                            text: modelData.day
                            color: index === 0 ? root.accent : root.foreground
                            font.pixelSize: 12
                            font.bold: index === 0
                            font.family: "sans-serif"
                            Layout.preferredWidth: 42
                        }
                        Text {
                            text: modelData.icon
                            color: "#f9e2af"
                            font.pixelSize: 20
                            font.family: "JetBrainsMono Nerd Font"
                            Layout.preferredWidth: 26
                            horizontalAlignment: Text.AlignHCenter
                        }
                        Text {
                            text: modelData.min + "°"
                            color: "#7f849c"
                            font.pixelSize: 12
                            font.family: "sans-serif"
                            Layout.preferredWidth: 27
                            horizontalAlignment: Text.AlignRight
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            height: 5
                            radius: 3
                            color: "#45475a"

                            Rectangle {
                                readonly property real span: Math.max(1, root.weekMax - root.weekMin)
                                x: parent.width * Math.max(0, Math.min(1,
                                    (Number(modelData.min) - root.weekMin) / span))
                                width: Math.max(height, parent.width * Math.max(0, Math.min(1,
                                    (Number(modelData.max) - Number(modelData.min)) / span)))
                                height: parent.height
                                radius: 3
                                gradient: Gradient {
                                    orientation: Gradient.Horizontal
                                    GradientStop { position: 0.0; color: "#89b4fa" }
                                    GradientStop { position: 1.0; color: root.accent }
                                }
                            }
                        }
                        Text {
                            text: modelData.max + "°"
                            color: root.foreground
                            font.pixelSize: 12
                            font.bold: true
                            font.family: "sans-serif"
                            Layout.preferredWidth: 27
                        }
                    }
                }
            }

            Item { Layout.fillHeight: true }
        }
    }

}
