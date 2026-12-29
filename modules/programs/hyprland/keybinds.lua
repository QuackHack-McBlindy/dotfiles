-- ★ ─────────────────────────────────────────────────────────────────────── ★
-- dotfiles/home/hyprland/keybinds.lua ⮞ https://github.com/quackhack-mcblindy/dotfiles
-- » ★ QuackHack-McBLindy.com ★ «
-- ★ ─────────────────────────────────────────────────────────────────────── ★

-- `.lua` files in this directory are imported by Nix, Hyprland is ran from `/etc/xdg/hypr`

-- TO CHECK KEY NAMES USE: bash bk


--===============================--
-- APPLICATION REGISTRYT
--===============================--

apps = {
    --─────────────────────────────────
    -- QUICKSHELL WINDOWS
    notifications = {
        class = { "org.quickshell" },
        title = "Quack Notification History",
        process = "Quack Notification History",
        command = "quack-notification-history",
    },

    qwackify = {
        class = { "org.quickshell" },
        title = "Qwackify",
        process = "Qwackify",
        command = "Qwackify",
    },

    playlist = {
        class = { "org.quickshell" },
        title = "Qwackify Playlist",
        process = "Qwackify Playlist",
        command = "Qwackify Playlist",
    },

    search = {
        class = { "org.quickshell" },
        title = "Quack Search",
        process = "Quack Search",
        command = "quack-search",
    },

    calendar = {
        class = { "org.quickshell" },
        title = "Quack Calendar",
        process = "Quack Calendar",
        command = "quack-calendar",
    },

    network = {
        class = { "org.quickshell" },
        title = "Quack Network",
        process = "Quack Network",
        command = "quack-network",
    },

    weather = {
        class = { "org.quickshell" },
        title = "Quack Weather",
        process = "Quack Weather",
        command = "quack-weather",
    },

    trafiklab = {
        class = { "org.quickshell" },
        title = "Quack TrafikLab",
        process = "Quack TrafikLab",
        command = "quack-trafiklab",
    },

    --─────────────────────────────────
    kitty = {
        class = { "kitty" },
        title = "kitty",
        process = "kitty",
        command = "kitty",
    },


    ghostty = {
        class = { "com.mitchellh.ghostty" },
        title = "ghostty",
        process = "ghostty",
        command = "ghostty",
    },

    firefox = {
        class = { "firefox", "firefox-esr" },
        process = "firefox-esr",
        command = "firefox-esr",
    },

    brave = {
        class = { "brave-browser", "brave" },
        title = "New Tab - Brave",
        process = "brave-browser",
        command = "brave",
    },

    editor = {
        class = { "org.gnome.TextEditor" },
        title = "flake.nix (~ /dotfiles) - Text Editor",
        process = "gnome-text-editor",
        command = "gnome-text-editor",
    },

    gedit = {
        class = { "gedit" },
        title = "Untitled Document 1 - gedit",
        process = "gedit",
        command = "gedit",
    },

    thunar = {
        class = { "thunar" },
        title = "dotfiles - Thunar",
        process = "thunar",
        command = "thunar",
    },

    zigduck = {
        class = { "zigduck-qt" },
        title = "Zigduck",
        process = "zigduck-qt",
        command = "zigduck-qt",
    },

    duckpuck = {
        class = { "duckPUCK" },
        title = "duckPUCK",
        process = "duckPUCK",
        command = "duckPUCK",
    },

    element = {
        class = { "element-desktop" },
        title = "Element [1] | esp-rs",
        process = "element-desktop",
        command = "element",
    },

    vesktop = {
        class = { "vesktop" },
        title = "(17643) Discord | Vänner",
        process = "vesktop",
        command = "vesktop",
    },

    keepass = {
        class = { "KeePass2" },
        process = "keepass",
        command = "keepass",
    },

    calculator = {
        class = { "org.gnome.Calculator" },
        process = "gnome-calculator",
        command = "gnome-calculator",
    },

    hyprscreenshot = {
        class = { "hyprscreenshot" },
        process = "hyprscreenshot",
        command = "hyprscreenshot",
    },
}



--===============================--
-- DEFAULTS
--===============================--
local TERMINAL       = "kitty"
local BROWSER        = "firefox"
local EDITOR         = "editor"
local FILES          = "thunar"
local SCREENSHOT_DIR = os.getenv("HOME") .. "/.config/Screenshots"

--===============================--
-- APPLICATION HELPERS
--===============================--



--─────────────────────────────────
-- GET APPLICATION
local function app(name)
    local application = apps[name]

    assert(application, "Unknown application: " .. name)

    return application
end

--─────────────────────────────────
-- PROCESS CHECK
function isRunning(name)
    local application = app(name)

    local result = os.execute(
        "pgrep -x '" .. application.process .. "' >/dev/null 2>&1"
    )

    return result == true or result == 0
end

--─────────────────────────────────
-- LAUNCH
function launch(name)
    local application = app(name)

    hl.exec_cmd("uwsm app -- " .. application.command)
end


--─────────────────────────────────
-- TOGGLE
function toggle(name)
    local application = app(name)

    return
        "bash -c " ..
        "'" ..
        "if pgrep -x '" .. application.process .. "' >/dev/null 2>&1; then " ..
        "pkill -x '" .. application.process .. "'; " ..
        "else uwsm app -- " .. application.command .. "; fi" ..
        "'"
end

--─────────────────────────────────
-- RUN ONCE
function runOnce(name)
    local application = app(name)

    return
        "pgrep -x '" .. application.process .. "' >/dev/null 2>&1 || " ..
        "uwsm app -- " .. application.command
end

--===============================--
-- WINDOW HELPERS
--===============================--

--─────────────────────────────────
-- WINDOW MATCHING
local function matches(win, name)
    local application = app(name)

    -- CLASS MATCHING
    for _, class in ipairs(application.class or {}) do
        class = class:lower()

        if (win.class or ""):lower() == class
        or (win.initial_class or ""):lower() == class then
            return true
        end
    end

    -- TITLE MATCHING
    local titles = application.title or {}

    if type(titles) == "string" then
        titles = { titles }
    end

    for _, title in ipairs(titles) do
        title = title:lower()

        if (win.title or ""):lower():find(title, 1, true)
        or (win.initial_title or ""):lower():find(title, 1, true) then
            return true
        end
    end

    return false
end


--─────────────────────────────────
-- FOCUS WINDOW
local function focus(win)
    hl.dispatch(hl.dsp.focus({
        window = "address:" .. win.address
    }))
end


--─────────────────────────────────
-- MAXIMIZE WINDOW
local function maximize(win)
    local selector = "address:" .. win.address

    hl.dispatch(hl.dsp.focus({
        window = selector
    }))

    hl.dispatch(hl.dsp.window.fullscreen({
        window = selector,
        action = "set",
        mode = "maximized"
    }))
end


--===============================--
-- OPEN OR FOCUS
--===============================--

function openOrFocus(name)
    -- CHECK EXISTING WINDOWS
    for _, win in ipairs(hl.get_windows()) do
        if matches(win, name) then
            focus(win)
            return
        end
    end

    -- WAIT FOR NEW WINDOW
    local subscription

    subscription = hl.on("window.open", function(win)
        if matches(win, name) then
            subscription:remove()
            focus(win)
        end
    end)

    launch(name)
end


--===============================--
-- OPEN OR FOCUSFloat
--===============================--
function openOrFocusFloat(name)
    local function apply(win)
        local sel = "address:" .. win.address
        hl.dispatch(hl.dsp.focus({ window = sel }))
        if not win.floating then
            hl.dispatch(hl.dsp.window.float({ window = sel, action = "toggle" }))
        end
    end

    for _, win in ipairs(hl.get_windows()) do
        if matches(win, name) then
            apply(win)
            return
        end
    end

    local sub
    sub = hl.on("window.open", function(win)
        if matches(win, name) then
            sub:remove()
            apply(win)
        end
    end)

    launch(name)
end

--===============================--
-- OPEN OR FOCUS VARIABLE
--===============================--

function openOrFocusVar(command)
    if not command or command == "" then
        return
    end

    local executable = command:match("^%s*([^%s]+)")
    executable = executable:match("([^/]+)$")

    -- CHECK EXISTING WINDOWS
    for _, win in ipairs(hl.get_windows()) do
        if (win.class or ""):lower() == executable:lower()
        or (win.initial_class or ""):lower() == executable:lower()
        or (win.title or ""):lower():find(executable:lower(), 1, true) then
            focus(win)
            return
        end
    end

    -- WAIT FOR NEW WINDOW
    local subscription

    subscription = hl.on("window.open", function(win)
        if (win.class or ""):lower() == executable:lower()
        or (win.initial_class or ""):lower() == executable:lower()
        or (win.title or ""):lower():find(executable:lower(), 1, true) then
            subscription:remove()
            focus(win)
        end
    end)

    -- LAUNCH COMMAND
    hl.exec_cmd("uwsm app -- " .. command)
end



--===============================--
-- OPEN OR MAXIMIZE
--===============================--

function openOrMaximize(name)
    -- CHECK EXISTING WINDOWS
    for _, win in ipairs(hl.get_windows()) do
        if matches(win, name) then
            maximize(win)
            return
        end
    end

    -- WAIT FOR NEW WINDOW
    local subscription

    subscription = hl.on("window.open", function(win)
        if matches(win, name) then
            subscription:remove()
            maximize(win)
        end
    end)

    launch(name)
end



--===============================--
-- ZOOM
--===============================--

-- ZOOM / MAGNIFY
local function zoom(level)
    level = math.max(1, math.min(10, level))
    hl.config({ cursor = { zoom_factor = level } })
end


--===============================--
-- PRINTSCREEN
--===============================--

local function screenshotFile()
    return SCREENSHOT_DIR
        .. "/screenshot-"
        .. os.date("%Y-%m-%d_%H-%M-%S")
        .. ".png"
end

-- TAKES A POS AND SIZE AND CAPTURES THE RECTANGLE
local function grimScreenshot(x, y, width, height)
    if not x or not y or not width or not height then
        return
    end

    local geometry = string.format(
        "%d,%d %dx%d",
        math.floor(x),
        math.floor(y),
        math.floor(width),
        math.floor(height)
    )

    local file = screenshotFile()

    hl.exec_cmd(
        "mkdir -p " .. string.format("%q", SCREENSHOT_DIR) ..
        " && grim -g " .. string.format("%q", geometry) ..
        " " .. string.format("%q", file)
    )
end

-- CAPTURES ALL OUTPUTS
local function grimFullScreenshot()
    local file = screenshotFile()

    hl.exec_cmd(
        "mkdir -p " .. string.format("%q", SCREENSHOT_DIR) ..
        " && grim " .. string.format("%q", file)
    )
end

-- CAPTURE A SINGLE APP'S WINDOW BY REGISTRY NAME
local function screenshotApp(name)
    for _, win in ipairs(hl.get_windows()) do
        if matches(win, name) then
            local x = win.at.x or win.at[1]
            local y = win.at.y or win.at[2]
            local w = win.size.x or win.size[1]
            local h = win.size.y or win.size[2]

            grimScreenshot(x, y, w, h)
            return
        end
    end

    hl.exec_cmd("notify-send 'Screenshot' '" .. name .. " window is not open'")
end

--===============================--
-- KEYBINDINGS
--===============================--


--===============================--
-- MOUSE MOVEMENTS
--===============================--

-- DRAG WINDOW [SUPER + MOUSE 1]
hl.bind(
    mod .. " + mouse:272",
    function()
        zoom(1)
        hl.dispatch(hl.dsp.window.drag())
    end,
    { mouse = true }
)

-- RESIZE WINDOW
hl.bind(
    mod .. " + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true }
)

hl.bind(
    mod .. " + ALT + mouse:272",
    hl.dsp.window.resize(),
    { mouse = true }
)

-- FULLSCREEN [SUPER + MOUSE 3]
hl.bind(
    mod .. " + mouse:274",
    hl.dsp.window.fullscreen(),
    { click = true }
)





--===============================--
-- COMPOSITORS COMMANDS
--===============================--
-- KILL HYPRLAND [SUPER + SHIFT + E]
hl.bind(
    mod .. " + SHIFT + E",
    hl.dsp.exec_cmd("pkill Hyprland")
)

-- CLOSE WINDOW [SUPER + Q]
hl.bind(
    mod .. " + Q",
    hl.dsp.window.close()
)

-- CLOSE WINDOW [CTRL + Q]
hl.bind(
    "CTRL + Q",
    hl.dsp.window.close()
)

-- FULLSCREEN [SUPER + F]
hl.bind(
    mod .. " + F",
    hl.dsp.window.fullscreen()
)

-- NEW TERMINAL [SUPER + G]
hl.bind(
    mod .. " + G",
    function()
        zoom(1)
        _G.launch(TERMINAL)
    end
)

-- NEW TERMINAL [SUPER + §]
hl.bind(
    mod .. " + section",
    function()
        zoom(1)
        launch(TERMINAL)
    end
)

-- NEW BROWSER [SUPER + W]
hl.bind(
    mod .. " + W",
    function()
        zoom(3)
        launch(BROWSER)
    end
)

-- NEW EDITOR [SUPER + E]
hl.bind(
    mod .. " + E",
    function()
        zoom(1)
        launch(EDITOR)
    end
)

hl.bind(
    mod .. " + SHIFT + N",
    hl.dsp.group.next()
)

hl.bind(
    mod .. " + SHIFT + P",
    hl.dsp.group.prev()
)

hl.bind(
    mod .. " + R",
    hl.dsp.layout("togglesplit")
)

hl.bind(
    mod .. " + T",
    hl.dsp.window.float({ action = "toggle" })
)

hl.bind(
    mod .. " + P",
    hl.dsp.window.pseudo()
)


--===============================--
-- FULLSCREEN AN APP IF RUNNING ELSE OPEN THE APP
--===============================--

-- BROWSER [CTRL + W]
hl.bind("CTRL + W", function()
    hl.dispatch(hl.dsp.focus({ workspace = 2 }))
    _G.openOrMaximize(BROWSER)
    zoom(3)
end)

-- BRAVE [CTRL + SHIFT + W]
hl.bind("CTRL + SHIFT + W", function()
    hl.dispatch(hl.dsp.focus({ workspace = 2 }))
    _G.openOrMaximize("brave")
    zoom(3)
end)

--===============================--
-- OPEN OR FOCUS
--===============================--

-- TERMIANL [CTRL + G]
hl.bind("CTRL + G", function()
    openOrFocus(TERMINAL)
    zoom(1)
end)

-- TERMINAL [§]
hl.bind("section", function()
    hl.dispatch(hl.dsp.focus({ workspace = 1 }))
    openOrFocus(TERMINAL)
    zoom(2)
end)

hl.bind("CTRL + G", function()
    openOrFocusVar(os.getenv("TERMINAL"))
    zoom(1)
end)



-- QWACKIFY [CTRL + SHIFT + Q]
hl.bind("CTRL + SHIFT + Q", function()
    hl.exec_cmd("qs ipc call duckbar toggleMedia")
    zoom(1)
end)

--─────────────────────────────────
-- EDITOR [CTRL + E]
hl.bind("CTRL + E", function()
    hl.dispatch(hl.dsp.focus({ workspace = 3 }))
    openOrFocus(EDITOR)
    zoom(4)
end)

--─────────────────────────────────
-- ZIGDUCK [CTRL + SHIFT + Z]
hl.bind("CTRL + SHIFT + Z", function()
    hl.exec_cmd(toggle("zigduck"))
    zoom(1)
end)

--─────────────────────────────────
-- THUNAR: DOTFILES [CTRL + SHIFT + D]
hl.bind("CTRL + SHIFT + D", function()
    openOrFocus(FILES)
    zoom(3)
end)

-- THUNAR: HOME [CTRL + H]
hl.bind("CTRL + H", function()
    openOrFocus(FILES)
    zoom(3)
end)

--─────────────────────────────────
-- ELEMENT [SUPER + M]
hl.bind(
    mod .. " + M",
    function()
        openOrFocus("element")
        zoom(2)
    end
)

--─────────────────────────────────
-- VESKTOP [SUPER + D]
hl.bind(
    mod .. " + D",
    function()
        openOrMaximize("vesktop")
        zoom(2)
    end
)

--─────────────────────────────────
-- KEEPASS [SUPER + KP9]
hl.bind(
    mod .. " + KP_Prior",
    function()
        openOrFocus("keepass")
        zoom(1)
    end
)



--===============================--
-- UTILITY
--===============================--

-- MAGNIFIER ZOOM IN [NUM +]
hl.bind(
    "KP_Add",
    hl.dsp.exec_cmd("hypr-magnifier zoom-in"),
    { repeating = true }
)

-- MAGNIFIER ZOOM OUT [NUM -]
hl.bind(
    "KP_Subtract",
    hl.dsp.exec_cmd("hypr-magnifier zoom-out"),
    { repeating = true }
)

-- MAGNIFIER ON [SUPER + NUM+]
hl.bind(
    mod .. " + KP_Add",
    function()
        zoom(4)
    end,
    { repeating = true }
)

-- MAGNIFIER OFF [SUPER + NUM-]
hl.bind(
    mod .. " + KP_Subtract",
    function()
        zoom(1)
    end,
    { repeating = true }
)

--─────────────────────────────────
-- LOGOUT [SUPER + ESC]
hl.bind(
    mod .. " + Escape",
    function()
        hl.exec_cmd("qs ipc call duckbar toggleWlogout")
    end
)

-- LOCK SCREEM [SUPER + L]
hl.bind(
    mod .. " + L",
    hl.dsp.exec_cmd("hypr-magnifier set-zoom 1; hyprlock")
)

-- LOCK SCREEN [SUPER + I]
hl.bind(
    mod .. " + I",
    hl.dsp.exec_cmd("hypr-magnifier set-zoom 1; hyprlock")
)



-- CALCULATOR [CALC]
--hl.bind(
--    "XF86Calculator",
--    hl.dsp.exec_cmd(toggle("calculator"))
--)

-- GNOME CONTROL CENTER [SUPER + U]
hl.bind(
    mod .. " + U",
    hl.dsp.exec_cmd("XDG_CURRENT_DESKTOP=gnome nix-shell -p gnome-control-center --run 'gnome-control-center'")
)

--===============================--
-- MOVE WINDOW FROM WORKSPACE
--===============================--
-- NEXT WORKSPACE [SUPER + RIGHT]
hl.bind(
    mod .. " + right",
    hl.dsp.window.move({ workspace = "m+1" })
)

-- PREVIOUS WORKSPACE [SUPER + LEFT]
hl.bind(
    mod .. " + left",
    hl.dsp.window.move({ workspace = "m-1" })
)


--===============================--
-- SCREENSHOT / SCREENRECORD
--===============================--

-- PRINT FULL-SCREEN CAPTURE [PRINT]
hl.bind(
    "Print",
    grimFullScreenshot,
    { locked = true }
)

-- PRINT APP WINDOW ONLY [SUPER + PRINT]
hl.bind(
    mod .. " + Print",
    function()
        screenshotApp("zigduck")
    end,
    { locked = true }
)


--===============================--
-- CYCLE WINDOWS
--===============================--
local function cycle_windows(direction)
    return hl.dsp.exec_cmd("hyprctl dispatch " .. direction)
end

hl.bind(
    mod .. " + Tab",
    -- cycle_windows("cyclenext"),
    -- { repeating = true }
    hl.dsp.exec_cmd("qs ipc call overview toggle")
)

hl.bind(
    "ALT_L + Tab",
    --cycle_windows("cyclenext"),
    hl.dsp.exec_cmd("qs ipc call overview toggle")
    --{ repeating = true }
)

hl.bind(
    "CTRL + SHIFT + Tab",
    cycle_windows("cycleprev"),
    { repeating = true }
)


--===============================--
-- CYCLE WORKSPACES
--===============================--
hl.bind(
    mod .. " + bracketleft",
    hl.dsp.focus({ workspace = "m-1" })
)

hl.bind(
    mod .. " + bracketright",
    hl.dsp.focus({ workspace = "m+1" })
)

--─────────────────────────────────
-- MOUSE WHEEL CYCLE
hl.bind(
    mod .. " + mouse_up",
    function()
        zoom(1)
        hl.dispatch(hl.dsp.focus({ workspace = "m-1" }))
    end
)

hl.bind(
    mod .. " + mouse_down",
    function()
        zoom(1)
        hl.dispatch(hl.dsp.focus({ workspace = "m+1" }))
    end
)


--===============================--
-- CYCLE MONITORS
--===============================--
hl.bind(
    mod .. " + SHIFT + bracketleft",
    hl.dsp.focus({ monitor = "l" })
)

hl.bind(
    mod .. " + SHIFT + bracketright",
    hl.dsp.focus({ monitor = "r" })
)

-- FOCUSED WORKSPACE --> left/right monitors
hl.bind(
    mod .. " + SHIFT + ALT + bracketleft",
    hl.dsp.workspace.move({ monitor = "l" })
)

hl.bind(
    mod .. " + SHIFT + ALT + bracketright",
    hl.dsp.workspace.move({ monitor = "r" })
)

-- WORKSPACES 1-10
for i = 1, 10 do
    local key = i % 10
    hl.bind(
        mod .. " + " .. key,
        hl.dsp.focus({ workspace = i })
    )
    hl.bind(
        mod .. " + SHIFT + " .. key,
        hl.dsp.window.move({ workspace = i })
    )
end


--===============================--
-- LAUNCHER
--===============================--

hl.bind(mod .. " + Space", function()
    local ws = hl.get_active_workspace()
    if not ws.has_fullscreen then
        hl.dispatch(hl.dsp.exec_cmd("hyprlauncher"))
    end
end, { release = true })

--===============================--
-- MEDIA
--===============================--
-- PLAY/PAUSE
hl.bind(
    "XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

-- PREVIOUS TRACK
hl.bind(
    "XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous"),
    { locked = true }
)

-- NEXT TRACK
hl.bind(
    "XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next"),
    { locked = true }
)

-- MUTE
hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true }
)

-- MIC MUTE
hl.bind(
    "XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true }
)

-- VOLUME UP
hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%+"),
    { locked = true, repeating = true }
)

-- VOLUME DOWN
hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%-"),
    { locked = true, repeating = true }
)

-- MICROPHONE UP
hl.bind(
    mod .. " + XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%-"),
    { locked = true, repeating = true }
)


-- MICROPHONE DOWN
hl.bind(
    mod .. " + XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%-"),
    { locked = true, repeating = true }
)
