// ★ ─────────────────────────────────────────────────────────────────────── ★
// dotfiles/home/.config/quickshell/components/WorkspaceOverview.qml ⮞ https://github.com/quackhack-mcblindy/dotfiles
// » ★ QuackHack-McBLindy.com ★ «
// ★ ─────────────────────────────────────────────────────────────────────── ★

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Widgets
import "OverviewLogic.js" as OverviewLogic

Scope {
    id: root

    property bool opened: false
    property string monitorName: ""
    property color backgroundColor: "#1e1e2e"
    property color panelColor: "#313244"
    property color textColor: "#cdd6f4"
    property color mutedColor: "#6c7086"
    property color accentColor: "#35d875"
    property var draggedWindow: null
    property real dragX: 0
    property real dragY: 0

    property var workspaceModel: []
    property var workspaceJson: []
    property var clientJson: []
    property var monitorJson: []
    property bool workspacesReady: false
    property bool clientsReady: false
    property bool monitorsReady: false
    property string pendingWorkspaceName: ""
    property string pendingWorkspaceMonitor: ""
    property string pendingWindowAddress: ""
    property string pendingActionType: ""
    property var pendingActionCommand: []
    property var hicolorIconCache: ({})

    readonly property int desktopEntriesRevision: DesktopEntries.applications.values.length

    IpcHandler {
        target: "overview"

        function toggle() {
            root.toggle();
        }
        function open() {
            if (!root.opened) root.toggle();
        }
        function close() {
            if (root.opened) root.close();
        }
    }

    function applySnapshot() {
        if (!workspacesReady || !clientsReady || !monitorsReady) return;
        workspaceModel = OverviewLogic.buildHyprctlModel(
            workspaceJson, clientJson, monitorJson
        );
        if (!monitorName) {
            for (var i = 0; i < monitorJson.length; ++i) {
                if (monitorJson[i].focused) {
                    monitorName = monitorJson[i].name;
                    break;
                }
            }
        }
    }

    function refreshSnapshot() {
        workspacesReady = false;
        clientsReady = false;
        monitorsReady = false;
        Hyprland.refreshToplevels();
        workspaceProcess.running = true;
        clientProcess.running = true;
        monitorProcess.running = true;
    }

    function toggle() {
        if (opened) {
            close();
            return;
        }
        monitorName = Hyprland.focusedMonitor
            ? Hyprland.focusedMonitor.name : "";
        opened = true;
        refreshSnapshot();
    }

    function close() {
        opened = false;
        draggedWindow = null;
    }

    function luaString(value) {
        return String(value)
            .replace(/\\/g, "\\\\")
            .replace(/"/g, "\\\"")
            .replace(/\r/g, "\\r")
            .replace(/\n/g, "\\n");
    }

    function runPendingAction(systemInfo) {
        var usesLua = /configProvider:\s*lua/i.test(systemInfo || "");
        if (pendingActionType === "workspace") {
            if (usesLua) {
                pendingActionCommand = [
                    "hyprctl", "eval",
                    'hl.dispatch(hl.dsp.focus({ workspace = "' +
                        luaString(pendingWorkspaceName) + '" }))'
                ];
            } else {
                pendingActionCommand = ["hyprctl", "dispatch", "workspace", pendingWorkspaceName];
            }
        } else if (pendingActionType === "window") {
            if (usesLua) {
                pendingActionCommand = [
                    "hyprctl", "eval",
                    'hl.dispatch(hl.dsp.focus({ window = "address:' +
                        pendingWindowAddress + '" }))'
                ];
            } else {
                pendingActionCommand = [
                    "hyprctl", "dispatch", "focuswindow",
                    "address:" + pendingWindowAddress
                ];
            }
        } else {
            return;
        }
        actionProcess.running = true;
    }

    function activateWorkspace(workspace) {
        if (!workspace) return;
        pendingWorkspaceName = String(workspace.name || "");
        pendingWorkspaceMonitor = String(workspace.monitor || "");
        if (!pendingWorkspaceName) return;
        if (pendingWorkspaceMonitor && pendingWorkspaceMonitor !== "Unassigned")
            Hyprland.dispatch("focusmonitor " + pendingWorkspaceMonitor);
        pendingActionType = "workspace";
        providerProcess.running = true;
        close();
    }

    function focusWindow(windowData) {
        if (!windowData || !/^0x[0-9a-fA-F]+$/.test(String(windowData.id || "")))
            return;
        pendingWindowAddress = String(windowData.id);
        pendingActionType = "window";
        providerProcess.running = true;
        close();
    }

    function beginDrag(windowData, scenePosition) {
        draggedWindow = windowData;
        dragX = scenePosition.x;
        dragY = scenePosition.y;
    }

    function updateDrag(scenePosition) {
        dragX = scenePosition.x;
        dragY = scenePosition.y;
    }

    function endDrag() {
        if (dragGhost.Drag.active) dragGhost.Drag.drop();
        Qt.callLater(function() { root.draggedWindow = null; });
    }

    function moveWindow(windowData, targetWorkspace) {
        if (!windowData || !targetWorkspace
                || !OverviewLogic.canMoveWindow(
                    windowData.id,
                    windowData.sourceWorkspace,
                    targetWorkspace.source
                )) return;

        Hyprland.dispatch(
            "movetoworkspace " + targetWorkspace.name + ",address:" + windowData.id
        );
        root.refreshSnapshot();
    }

    function windowIdentifiers(windowData) {
        var out = [];
        if (!windowData) return out;
        var keys = ["class", "initialClass", "appName"];
        for (var i = 0; i < keys.length; ++i) {
            var value = String(windowData[keys[i]] || "").trim();
            if (value && out.indexOf(value) === -1) out.push(value);
        }
        return out;
    }

    function matchDesktopEntryFallback(id) {
        var lower = id.toLowerCase();
        var entries = DesktopEntries.applications.values;
        for (var i = 0; i < entries.length; ++i) {
            var entry = entries[i];
            if (entry.startupClass
                    && entry.startupClass.toLowerCase() === lower)
                return entry;
            if (entry.name
                    && entry.name.toLowerCase() === lower)
                return entry;
            if (entry.id) {
                var entryId = entry.id.toLowerCase();
                if (entryId === lower
                        || entryId.endsWith("." + lower)
                        || lower.endsWith("." + entryId))
                    return entry;
            }
        }
        return null;
    }

    function desktopEntryFor(windowData) {
        var _rev = desktopEntriesRevision;
        var ids = windowIdentifiers(windowData);
        for (var i = 0; i < ids.length; ++i) {
            var entry = DesktopEntries.heuristicLookup(ids[i]);
            if (entry) return entry;
            entry = matchDesktopEntryFallback(ids[i]);
            if (entry) return entry;
        }
        return null;
    }

    function iconSourceFor(windowData) {
        var entry = desktopEntryFor(windowData);
        if (entry && entry.icon) {
            if (String(entry.icon).startsWith("/"))
                return String(entry.icon);

            var names = [entry.icon];
            var shortName = entry.icon.split(".").pop();
            if (shortName && shortName !== entry.icon)
                names.push(shortName);

            if (entry.categories) {
                if (entry.categories.indexOf("FileManager") !== -1)
                    names.push("folder");
                if (entry.categories.indexOf("WebBrowser") !== -1)
                    names.push("web-browser");
            }

            for (var i = 0; i < names.length; ++i) {
                var path = Quickshell.iconPath(names[i], true);
                if (path) return path;
            }
        }

        var ids = windowIdentifiers(windowData);
        for (var j = 0; j < ids.length; ++j) {
            var direct = Quickshell.iconPath(ids[j], true);
            if (direct) return direct;
        }
        var entry2 = desktopEntryFor(windowData);
        if (entry2 && entry2.icon && root.hicolorIconCache[entry2.icon])
            return "file://" + root.hicolorIconCache[entry2.icon];

        for (var k = 0; k < ids.length; ++k) {
            if (root.hicolorIconCache[ids[k]])
                return "file://" + root.hicolorIconCache[ids[k]];
        }

        return "";
    }

    Process {
        id: providerProcess
        command: ["hyprctl", "systeminfo"]
        stdout: StdioCollector {
            onStreamFinished: root.runPendingAction(this.text)
        }
    }

    Process {
        id: actionProcess
        command: root.pendingActionCommand
    }

    Process {
        id: workspaceProcess
        command: ["hyprctl", "-j", "workspaces"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.workspaceJson = OverviewLogic.parseJson(this.text);
                root.workspacesReady = true;
                root.applySnapshot();
            }
        }
    }

    Process {
        id: clientProcess
        command: ["hyprctl", "-j", "clients"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.clientJson = OverviewLogic.parseJson(this.text);
                root.clientsReady = true;
                root.applySnapshot();
            }
        }
    }

    Process {
        id: hicolorScanProcess
        running: true
        command: ["bash", "-c",
            "for d in $(echo \"$XDG_DATA_DIRS\" | tr ':' ' '); do " +
            "  find \"$d/icons/hicolor\" -type f \\( -name '*.png' -o -name '*.svg' \\) 2>/dev/null; " +
            "done"
        ]
        stdout: StdioCollector {
            onStreamFinished: {
                var map = {};
                var lines = text.trim().split("\n").filter(function(l) { return l.length > 0; });
                for (var i = 0; i < lines.length; ++i) {
                    var fname = lines[i].split("/").pop();
                    var name = fname.replace(/\.(png|svg)$/, "");
                    if (!map[name]) map[name] = lines[i];
                }
                root.hicolorIconCache = map;
            }
        }
    }

    Process {
        id: monitorProcess
        command: ["hyprctl", "-j", "monitors"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.monitorJson = OverviewLogic.parseJson(this.text);
                root.monitorsReady = true;
                root.applySnapshot();
            }
        }
    }

    Timer {
        interval: 1000
        repeat: true
        running: root.opened
        onTriggered: root.refreshSnapshot()
    }

    Variants {
        model: Quickshell.screens

        delegate: PanelWindow {
            id: overviewWindow
            required property var modelData
            readonly property var monitor: Hyprland.monitorFor(screen)

            screen: modelData
            visible: root.opened && monitor && monitor.name === root.monitorName
            anchors {
                top: true
                bottom: true
                left: true
                right: true
            }
            exclusiveZone: 0
            color: "transparent"
            WlrLayershell.namespace: "duckbar:workspace-overview"
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.keyboardFocus: visible
                ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

            Shortcut {
                sequence: "Escape"
                enabled: overviewWindow.visible
                onActivated: root.close()
            }

            Rectangle {
                anchors.fill: parent
                color: Qt.rgba(0, 0, 0, 0.72)

                MouseArea {
                    anchors.fill: parent
                    onClicked: root.close()
                }
            }

            Rectangle {
                anchors.centerIn: parent
                width: Math.min(parent.width * 0.9, 1500)
                height: Math.min(parent.height * 0.84, 1000)
                radius: 18
                color: root.panelColor
                border.width: 1
                border.color: Qt.rgba(0.53, 0.83, 0.98, 0.35)

                MouseArea {
                    anchors.fill: parent
                    onClicked: mouse => mouse.accepted = true
                }

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 14

                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "Workspace Overview"
                            color: root.textColor
                            font.pixelSize: 22
                            font.bold: true
                        }

                        Item { Layout.fillWidth: true }

                        Text {
                            text: root.workspaceModel.length + " workspaces · "
                                + root.workspaceModel.reduce(function(total, item) {
                                    return total + item.windowCount;
                                }, 0) + " windows"
                            color: root.mutedColor
                            font.pixelSize: 12
                        }

                        Rectangle {
                            width: 30
                            height: 30
                            radius: 8
                            color: closeMouse.containsMouse
                                ? Qt.rgba(1, 1, 1, 0.12) : "transparent"

                            Text {
                                anchors.centerIn: parent
                                text: "×"
                                color: root.textColor
                                font.pixelSize: 22
                            }

                            MouseArea {
                                id: closeMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: root.close()
                            }
                        }
                    }

                    Text {
                        visible: root.workspaceModel.length === 0
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        text: "No workspaces are currently available."
                        color: root.mutedColor
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        font.pixelSize: 15
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        visible: root.workspaceModel.length > 0
                        columns: width > 1100 ? 4 : (width > 720 ? 3 : 2)
                        rowSpacing: 12
                        columnSpacing: 12

                        Repeater {
                            model: root.workspaceModel

                            delegate: Rectangle {
                                id: workspaceCard
                                required property var modelData

                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.minimumWidth: 190
                                Layout.minimumHeight: 160
                                radius: 12
                                color: modelData.focused
                                    ? Qt.rgba(0.21, 0.85, 0.46, 0.15)
                                    : Qt.rgba(1, 1, 1, 0.035)
                                border.width: modelData.focused ? 2 : 1
                                border.color: modelData.focused
                                    ? root.accentColor : Qt.rgba(1, 1, 1, 0.12)

                                DropArea {
                                    anchors.fill: parent
                                    keys: ["overview-window"]
                                    onDropped: drop => root.moveWindow(
                                        drop.source.windowData,
                                        workspaceCard.modelData
                                    )
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    z: -1
                                    onClicked: root.activateWorkspace(workspaceCard.modelData)
                                }

                                ColumnLayout {
                                    anchors.fill: parent
                                    anchors.margins: 10
                                    spacing: 8

                                    Item {
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: 24

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: root.activateWorkspace(
                                                workspaceCard.modelData
                                            )
                                        }

                                        Text {
                                            anchors.left: parent.left
                                            anchors.verticalCenter: parent.verticalCenter
                                            text: workspaceCard.modelData.displayName
                                            color: root.textColor
                                            font.bold: true
                                            font.pixelSize: 14
                                        }

                                        Text {
                                            anchors.right: parent.right
                                            anchors.verticalCenter: parent.verticalCenter
                                            text: workspaceCard.modelData.monitor
                                            color: root.mutedColor
                                            font.pixelSize: 10
                                        }
                                    }

                                    GridLayout {
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                        columns: workspaceCard.modelData.windows.length === 1 ? 1 : 2
                                        rowSpacing: 6
                                        columnSpacing: 6

                                        Repeater {
                                            model: workspaceCard.modelData.windows

                                            delegate: Rectangle {
                                                id: windowCard
                                                required property var modelData
                                                property var windowData: modelData
                                                readonly property bool isSingleWindow:
                                                    workspaceCard.modelData.windows.length === 1
                                                readonly property string iconSource:
                                                    root.iconSourceFor(windowCard.windowData)

                                                Layout.fillWidth: true
                                                Layout.fillHeight: true
                                                Layout.minimumHeight: 72
                                                radius: 8
                                                color: Qt.rgba(0, 0, 0, 0.24)
                                                clip: true
                                                opacity: dragHandler.active ? 0.35 : 1
                                                border.width: modelData.urgent ? 2 : 0
                                                border.color: "#f38ba8"

                                                IconImage {
                                                    id: appIcon
                                                    anchors.centerIn: parent
                                                    implicitWidth: windowCard.isSingleWindow
                                                        ? Math.min(
                                                            Math.min(parent.width, parent.height) * 0.55,
                                                            220
                                                        )
                                                        : Math.min(parent.width * 0.55, 56)
                                                    implicitHeight: implicitWidth
                                                    source: windowCard.iconSource
                                                    visible: status === Image.Ready
                                                }

                                                ColumnLayout {
                                                    anchors.centerIn: parent
                                                    visible: appIcon.status !== Image.Ready

                                                    Text {
                                                        Layout.fillWidth: true
                                                        text: windowCard.windowData.appName
                                                        color: root.textColor
                                                        font.pixelSize: 11
                                                        font.bold: true
                                                        horizontalAlignment: Text.AlignHCenter
                                                        elide: Text.ElideRight
                                                    }
                                                    Text {
                                                        Layout.fillWidth: true
                                                        text: windowCard.windowData.title
                                                        color: root.mutedColor
                                                        font.pixelSize: 9
                                                        horizontalAlignment: Text.AlignHCenter
                                                        elide: Text.ElideRight
                                                    }
                                                }

                                                Rectangle {
                                                    anchors.left: parent.left
                                                    anchors.right: parent.right
                                                    anchors.top: parent.top
                                                    height: 28
                                                    color: Qt.rgba(0, 0, 0, 0.68)

                                                    Text {
                                                        anchors.fill: parent
                                                        anchors.leftMargin: 7
                                                        anchors.rightMargin: 7
                                                        text: windowCard.windowData.title
                                                        color: root.textColor
                                                        font.pixelSize: 9
                                                        verticalAlignment: Text.AlignVCenter
                                                        elide: Text.ElideRight
                                                    }
                                                }

                                                MouseArea {
                                                    anchors.fill: parent
                                                    enabled: !dragHandler.active
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: root.focusWindow(windowCard.windowData)
                                                }

                                                DragHandler {
                                                    id: dragHandler
                                                    target: null
                                                    onCentroidChanged: {
                                                        if (active) root.updateDrag(
                                                            centroid.scenePosition
                                                        );
                                                    }
                                                    onActiveChanged: {
                                                        if (active) {
                                                            windowCard.windowData.sourceWorkspace =
                                                                workspaceCard.modelData.source;
                                                            root.beginDrag(
                                                                windowCard.windowData,
                                                                centroid.scenePosition
                                                            );
                                                        } else {
                                                            root.endDrag();
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }

                                    Text {
                                        visible: workspaceCard.modelData.empty
                                        text: "Empty workspace — click to switch"
                                        color: root.mutedColor
                                        font.pixelSize: 10
                                        Layout.alignment: Qt.AlignCenter
                                    }
                                }
                            }
                        }
                    }
                }
            }

            Rectangle {
                id: dragGhost
                visible: root.draggedWindow !== null
                width: 190
                height: 42
                radius: 8
                z: 1000
                x: root.dragX - width / 2
                y: root.dragY - height / 2
                color: root.accentColor
                property var windowData: root.draggedWindow
                Drag.active: visible
                Drag.source: dragGhost
                Drag.keys: ["overview-window"]
                Drag.hotSpot.x: width / 2
                Drag.hotSpot.y: height / 2

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 6
                    spacing: 6

                    IconImage {
                        Layout.preferredWidth: 24
                        Layout.preferredHeight: 24
                        source: root.iconSourceFor(dragGhost.windowData)
                        visible: status === Image.Ready
                    }

                    Text {
                        Layout.fillWidth: true
                        text: root.draggedWindow ? root.draggedWindow.title : ""
                        color: root.backgroundColor
                        font.bold: true
                        font.pixelSize: 10
                        elide: Text.ElideRight
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }
    }
}
