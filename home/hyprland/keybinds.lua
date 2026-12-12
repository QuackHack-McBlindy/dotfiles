-- ★ ─────────────────────────────────────────────────────────────────────── ★
-- dotfiles/home/hyprland/keybinds.lua ⮞ https://github.com/quackhack-mcblindy/dotfiles
-- » ★ QuackHack-McBLindy.com ★ «
-- ★ ─────────────────────────────────────────────────────────────────────── ★

-- `.lua` files in this directory are imported by Nix, Hyprland is ran from `/etc/xdg/hypr`

--===============================--
-- KEYBINDINGS
--===============================--

-- HELPERS

local function toggle(program)
	local prog = program:sub(1, 14)
	return "pkill " .. prog .. " || uwsm app -- " .. program
end

local function runOnce(program)
	return "pgrep " .. program .. " || uwsm app -- " .. program
end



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

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mod .. " + ALT + mouse:272", hl.dsp.window.resize(), { mouse = true })
hl.bind(mod .. " + mouse:274", hl.dsp.window.fullscreen(), { click = true })


--===============================--
-- COMPOSITORS COMMANDS
--===============================--
hl.bind(mod .. " + SHIFT + E", hl.dsp.exec_cmd("pkill Hyprland"))
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind("CTRL + Q",         hl.dsp.window.close())
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + G", hl.dsp.exec_cmd("uwsm app -- ghostty"))
hl.bind(mod .. " + W", hl.dsp.exec_cmd("uwsm app -- firefox-esr"))
hl.bind(mod .. " + E", hl.dsp.exec_cmd("uwsm app -- gnome-text-editor"))
hl.bind(mod .. " + SHIFT + N", hl.dsp.group.next())
hl.bind(mod .. " + SHIFT + P", hl.dsp.group.prev())
hl.bind(mod .. " + R", hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + P", hl.dsp.window.pseudo())


--===============================--
-- NAXUNUZE APP WINDOW IF RUNNING ELSE OPEN THE APP
--===============================--

-- FIREFOX
hl.bind("CTRL + W", function()
    openOrMaximize("firefox", "firefox-esr")
end)

--===============================--
-- OPEN OR FOCUS
--===============================--

-- TERMIANL
hl.bind("CTRL + G", function()
    openOrFocus("com.mitchellh.ghostty", "ghostty")
end)

-- EDITOR
hl.bind("CTRL + E", function()
    openOrFocus("gnome-text-editor", "gnome-text-editor")
end)

-- THUNAR: DOTFILES
hl.bind("CTRL + SHIFT + D", hl.dsp.exec_cmd("uwsm app -- thunar $HOME/dotfiles"))

-- THUNAR: HOME
hl.bind("CTRL + H",         hl.dsp.exec_cmd("uwsm app -- thunar $HOME"))



--===============================--
-- UTILITY
--===============================--

-- MAGNIFIER: ZOOM IN/OUT
hl.bind("KP_Add",      hl.dsp.exec_cmd("hypr-magnifier zoom-in"),  { repeating = true })
hl.bind("KP_Subtract", hl.dsp.exec_cmd("hypr-magnifier zoom-out"), { repeating = true })

-- MAGNIFIER: ON/OFF
hl.bind(mod .. " + KP_Add",      hl.dsp.exec_cmd("hypr-magnifier set-		zoom 3"), { repeating = true })
hl.bind(mod .. " + KP_Subtract", hl.dsp.exec_cmd("hypr-magnifier set-zoom 1"), { repeating = true })

hl.bind(mod .. " + Escape", hl.dsp.exec_cmd(toggle("wlogout") .. " -p layer-shell"))
hl.bind(mod .. " + L", hl.dsp.exec_cmd("hypr-magnifier set-zoom 1; hyprlock"))
hl.bind(mod .. " + I", hl.dsp.exec_cmd("hypr-magnifier set-zoom 1; hyprlock"))
hl.bind(mod .. " + O", hl.dsp.exec_cmd(runOnce("wl-ocr")))
hl.bind("XF86Favorites", hl.dsp.exec_cmd(runOnce("wl-ocr")))
hl.bind("XF86Calculator", hl.dsp.exec_cmd(toggle("gnome-calculator")))
hl.bind(mod .. " + U", hl.dsp.exec_cmd("XDG_CURRENT_DESKTOP=gnome " .. runOnce("gnome-control-center")))

-- MOVE FOCUS
hl.bind(mod .. " + left", hl.dsp.focus({ direction = "l" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mod .. " + up", hl.dsp.focus({ direction = "u" }))
hl.bind(mod .. " + down", hl.dsp.focus({ direction = "d" }))

--===============================--
-- SCREENSHOT / SCREENRECORD
--===============================--

local area_screenshot = runOnce("hyprscreenshot")
local record = runOnce("gpu-screen-recorder-gtk")

hl.bind("Print", hl.dsp.exec_cmd(area_screenshot))
hl.bind(mod .. " + SHIFT + R", hl.dsp.exec_cmd(area_screenshot))
hl.bind("ALT + Print", hl.dsp.exec_cmd(record))
hl.bind(mod .. " + SHIFT + ALT + R", hl.dsp.exec_cmd(record))


--===============================--
-- CYCLE WINDOWS
--===============================--
local function cycle_windows(direction)
    return hl.dsp.exec_cmd("hyprctl dispatch " .. direction)
end

hl.bind(mod .. " + Tab", cycle_windows("cyclenext"), { repeating = true })
hl.bind("ALT + Tab", cycle_windows("cyclenext"), { repeating = true })
hl.bind("CTRL + Tab", cycle_windows("cyclenext"), { repeating = true })
hl.bind("CTRL + SHIFT + Tab", cycle_windows("cycleprev"), { repeating = true })


--===============================--
-- CYCLE WORKSPACES
--===============================--
hl.bind(mod .. " + bracketleft", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mod .. " + bracketright", hl.dsp.focus({ workspace = "m+1" }))

--===============================--
-- CYCLE MONITORS
--===============================--
hl.bind(mod .. " + SHIFT + bracketleft", hl.dsp.focus({ monitor = "l" }))
hl.bind(mod .. " + SHIFT + bracketright", hl.dsp.focus({ monitor = "r" }))

-- FOCUSED WORKSPACE -> left/right monitors
hl.bind(mod .. " + SHIFT + ALT + bracketleft", hl.dsp.workspace.move({ monitor = "l" }))
hl.bind(mod .. " + SHIFT + ALT + bracketright", hl.dsp.workspace.move({ monitor = "r" }))

-- WORKSPACES 1-10
for i = 1, 10 do
	local key = i % 10
	hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end


--===============================--
-- LAUNCHER
--===============================--

hl.bind(mod .. " + Space", function()
	local ws = hl.get_active_workspace()
	if not ws.has_fullscreen then
		hl.dispatch(hl.dsp.exec_cmd("vicinae toggle"))
	end
end, { release = true })

--===============================--
-- MEDIA
--===============================--

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })

-- VOLUME
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%-"),
	{ locked = true, repeating = true }
)
