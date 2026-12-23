.pragma library

function stringValue(value) {
    return value === undefined || value === null ? "" : String(value);
}

function parseJson(text) {
    try {
        var value = JSON.parse(text || "[]");
        return Array.isArray(value) ? value : [];
    } catch (error) {
        return [];
    }
}

function truncateTitle(value, maximumLength) {
    var text = stringValue(value);
    var limit = Math.max(2, Number(maximumLength) || 72);
    return text.length <= limit ? text : text.substring(0, limit - 1) + "…";
}

function buildHyprctlModel(workspaces, clients, monitors) {
    var sourceWorkspaces = Array.isArray(workspaces) ? workspaces : [];
    var sourceClients = Array.isArray(clients) ? clients : [];
    var sourceMonitors = Array.isArray(monitors) ? monitors : [];
    var activeByMonitor = {};
    var focusedByMonitor = {};
    var result = [];

    for (var m = 0; m < sourceMonitors.length; ++m) {
        var monitor = sourceMonitors[m] || {};
        if (monitor.name && monitor.activeWorkspace)
            activeByMonitor[monitor.name] = monitor.activeWorkspace.id;
        if (monitor.name)
            focusedByMonitor[monitor.name] = monitor.focused === true;
    }

    for (var i = 0; i < sourceWorkspaces.length; ++i) {
        var rawWorkspace = sourceWorkspaces[i] || {};
        var workspaceId = rawWorkspace.id;
        var workspaceName = stringValue(rawWorkspace.name || workspaceId);
        if (!workspaceName) continue;

        var windows = [];
        for (var j = 0; j < sourceClients.length; ++j) {
            var client = sourceClients[j] || {};
            var clientWorkspace = client.workspace || {};
            if (Number(clientWorkspace.id) !== Number(workspaceId)
                    && stringValue(clientWorkspace.name) !== workspaceName)
                continue;

            var address = stringValue(client.address);
            if (!address) continue;
            var appName = stringValue(client.class || client.initialClass || "Application");
            var title = stringValue(client.title || appName || "Window");
            windows.push({
                id: address,
                appName: appName,
                title: truncateTitle(title, 72),
                urgent: client.urgent === true,
                active: client.focused === true,
                wayland: null
            });
        }

        var monitorName = stringValue(rawWorkspace.monitor || "Unassigned");
        var isActive = rawWorkspace.hasfocus === true
            || rawWorkspace.active === true
            || (activeByMonitor[monitorName] !== undefined
                && Number(activeByMonitor[monitorName]) === Number(workspaceId));

        result.push({
            id: workspaceId,
            name: workspaceName,
            displayName: workspaceName,
            monitor: monitorName,
            active: isActive,
            focused: rawWorkspace.hasfocus === true || rawWorkspace.focused === true
                || (focusedByMonitor[monitorName] === true
                    && activeByMonitor[monitorName] !== undefined
                    && Number(activeByMonitor[monitorName]) === Number(workspaceId)),
            urgent: windows.some(function(windowData) { return windowData.urgent; }),
            source: { id: workspaceId, name: workspaceName },
            windows: windows,
            windowCount: windows.length,
            empty: windows.length === 0
        });
    }

    result.sort(function(a, b) {
        var monitorOrder = a.monitor.localeCompare(b.monitor);
        if (monitorOrder !== 0) return monitorOrder;
        return Number(a.id) - Number(b.id);
    });
    return result;
}

function canMoveWindow(windowId, sourceWorkspace, targetWorkspace) {
    return !!stringValue(windowId)
        && !!sourceWorkspace
        && !!targetWorkspace
        && stringValue(sourceWorkspace.name) !== stringValue(targetWorkspace.name);
}
