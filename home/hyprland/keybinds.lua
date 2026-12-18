-- ★ ─────────────────────────────────────────────────────────────────────── ★
-- dotfiles/home/hyprland/keybinds.lua ⮞ https://github.com/quackhack-mcblindy/dotfiles
-- » ★ QuackHack-McBLindy.com ★ «
-- ★ ─────────────────────────────────────────────────────────────────────── ★

-- `.lua` files in this directory are imported by Nix, Hyprland is ran from `/etc/xdg/hypr`

--===============================--
-- KEYBINDINGS
--===============================--

-- TO CHECK KEY NAMES USE: nix-shell -p wev --run 'wev | grep --line-buffered -oP "sym: \K\S+"'


--===============================--
-- HELPERS
--===============================--

local function toggle(program)
	return "pkill " .. program .. " || uwsm app -- " .. program
end

local function runOnce(program)
	return "pgrep " .. program .. " || uwsm app -- " .. program
end

--─────────────────────────────────
-- ZOOM / MAGNIFY
local function zoom(level)
    level = math.max(1, math.min(10, level))
    hl.config({ cursor = { zoom_factor = level } })
end

--─────────────────────────────────
-- OPEN OR FOCUS
local function openOrFocus(class, command)
    local function matches(win)
        local target = class:lower()

        return (win.class or ""):lower() == target
            or (win.initial_class or ""):lower() == target
    end

    local function focus(win)
        hl.dispatch(hl.dsp.focus({ window = "address:" .. win.address }))
    end

    for _, win in ipairs(hl.get_windows()) do
        if matches(win) then
            focus(win)
            return
        end
    end

    local subscription

    subscription = hl.on("window.open", function(win)
        if matches(win) then
            subscription:remove()
            focus(win)
        end
    end)

    hl.exec_cmd("uwsm app -- " .. command)
end


--─────────────────────────────────
-- OPEN OR FOCUS AND NAVIGATE
local function thunarNavigate(path)
    openOrFocus("thunar", "")
    hl.exec_cmd("dbus-send --session --dest=org.xfce.Thunar --type=method_call " ..
                "/org/xfce/FileManager org.xfce.FileManager.DisplayFolder string:" .. path)
end


--─────────────────────────────────
-- OPEN OR MAXIMIZE
local function openOrMaximize(class, command)
    local function matches(win)
        local target = class:lower()

        return (win.class or ""):lower() == target
            or (win.initial_class or ""):lower() == target
    end

    local function focusAndMaximize(win)
        local selector = "address:" .. win.address

        hl.dispatch(hl.dsp.focus({ window = selector }))

        hl.dispatch(hl.dsp.window.fullscreen({
            window = selector,
            action = "set",
            mode = "maximized"
        }))
    end


    for _, win in ipairs(hl.get_windows()) do
        if matches(win) then
            focusAndMaximize(win)
            return
        end
    end

    local subscription

    subscription = hl.on("window.open", function(win)
        if matches(win) then
            subscription:remove()
            focusAndMaximize(win)
        end
    end)

    hl.exec_cmd("uwsm app -- " .. command)
end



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
        hl.dispatch(hl.dsp.exec_cmd("uwsm app -- ghostty"))
    end
)

-- NEW TERMINAL [SUPER + §]
hl.bind(
    mod .. " + section",
    function()
        zoom(1)
        hl.dispatch(hl.dsp.exec_cmd("uwsm app -- ghostty"))
    end
)

-- NEW BROWSER [SUPER + W]
hl.bind(
    mod .. " + W",
    function()
        zoom(3)
        hl.dispatch(hl.dsp.exec_cmd("uwsm app -- firefox-esr"))
    end
)

-- NEW EDITOR [SUPER + E]
hl.bind(
    mod .. " + E",
    function()
        zoom(1)
        hl.dispatch(hl.dsp.exec_cmd("uwsm app -- gnome-text-editor"))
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

-- FIREFOX [CTRL + W]
hl.bind("CTRL + W", function()
    openOrMaximize("firefox", "firefox-esr")
    zoom(4)
end)

--===============================--
-- OPEN OR FOCUS
--===============================--

-- TERMIANL [CTRL + G]
hl.bind("CTRL + G", function()
    openOrFocus("com.mitchellh.ghostty", "ghostty")
    zoom(1)
end)

-- TERMINAL [§]
hl.bind("section", function()
    openOrFocus("com.mitchellh.ghostty", "ghostty")
    zoom(1)
end)

--─────────────────────────────────
-- EDITOR
hl.bind("CTRL + E", function()
    openOrFocus("org.gnome.TextEditor", "gnome-text-editor")
    zoom(4)
end)

--─────────────────────────────────
-- ZIGDUCK [CTRL + SHIFT + Z]
hl.bind("CTRL + SHIFT + Z", function()
    openOrFocus("zigduck-qt", "zigduck-qt")
    zoom(1)
end)

--─────────────────────────────────
-- THUNAR: DOTFILES
hl.bind("CTRL + SHIFT + D", function()
    openOrFocus("thunar", "thunar $HOME/dotfiles")
    zoom(3)
end)

-- THUNAR: HOME
hl.bind("CTRL + H", function()
    openOrFocus("thunar", "thunar $HOME")
    zoom(3)
end)

--─────────────────────────────────
-- ELEMENT [SUPER + M]
hl.bind(
    mod .. " + M",
    function()
        openOrFocus("element-desktop", "element")
        zoom(2)
    end
)

--─────────────────────────────────
-- VESKTOP [SUPER + D]
hl.bind(
    mod .. " + D",
    function()
        openOrMaximize("vesktop", "vesktop")
        zoom(2)
    end
)

--─────────────────────────────────
-- KEEPASS [SUPER + KP9]
hl.bind(
    mod .. " + KP_Prior",
    function()
        openOrFocus("KeePass2", "keepass")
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
    hl.dsp.exec_cmd(toggle("wlogout") .. " -p layer-shell")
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

--─────────────────────────────────
-- OCR [SUPER + O]
hl.bind(
    mod .. " + O",
    hl.dsp.exec_cmd(runOnce("wl-ocr"))
)

hl.bind(
    "XF86Favorites",
    hl.dsp.exec_cmd(runOnce("wl-ocr"))
)

-- CALCULATOR [CALC]
hl.bind(
    "XF86Calculator",
    hl.dsp.exec_cmd(toggle("gnome-calculator"))
)

-- GNOME CONTROL CENTER [SUPER + U]
hl.bind(
    mod .. " + U",
    hl.dsp.exec_cmd(
        "XDG_CURRENT_DESKTOP=gnome " ..
        "pgrep -f gnome-control-center || " ..
        "uwsm app -- nix-shell -p gnome-control-center --run 'gnome-control-center'"
    )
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

local screenshot = runOnce("hyprscreenshot")
local record = runOnce("gpu-screen-recorder-gtk")

-- SCREENSHOT [PRINT]
hl.bind(
    "Print",
    hl.dsp.exec_cmd(screenshot),
    { locked = true }
)

-- SCREENSHOT [SUPER + SHIFT + R]
hl.bind(
    mod .. " + SHIFT + R",
    hl.dsp.exec_cmd(screenshot)
)

--─────────────────────────────────
-- RECORD SCREEN [ALT + PRINT]
hl.bind(
    "ALT + Print",
    hl.dsp.exec_cmd(record)
)


--===============================--
-- CYCLE WINDOWS
--===============================--
local function cycle_windows(direction)
    return hl.dsp.exec_cmd("hyprctl dispatch " .. direction)
end

hl.bind(
    mod .. " + Tab",
    cycle_windows("cyclenext"),
    { repeating = true }
)

hl.bind(
    "ALT + Tab",
    cycle_windows("cyclenext"),
    { repeating = true }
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
    hl.dsp.focus({ workspace = "m-1" })
)

hl.bind(
    mod .. " + mouse_down",
    hl.dsp.focus({ workspace = "m+1" })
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
