-- ★ ─────────────────────────────────────────────────────────────────────── ★
-- dotfiles/home/hyprland/rules.lua ⮞ https://github.com/quackhack-mcblindy/dotfiles
-- » ★ QuackHack-McBLindy.com ★ «
-- ★ ─────────────────────────────────────────────────────────────────────── ★

-- `.lua` files in this directory are imported by Nix, Hyprland is ran from `/etc/xdg/hypr`

--===============================--
-- LAYERS
--===============================--

-- BLURRED + LOW OPACITY LAYERS
hl.layer_rule({
    match = { namespace = "^(quickshell:notifications:overlay|quickshell:osd|vicinae|logout_dialog|quickshell:sidebar|quickshell:popup)$" },
    blur = true,
})

hl.layer_rule({
    match = { namespace = "^(quickshell:osd)$" },
    ignore_alpha = 0.2,
})

hl.layer_rule({
    match = { namespace = "^(vicinae|logout_dialog|quickshell:popup)$" },
    ignore_alpha = 0.5,
})

hl.layer_rule({
    match = { namespace = "^(quickshell:sidebar|quickshell:notifications:overlay)$" },
    ignore_alpha = 0.4,
})

hl.layer_rule({
    match = { namespace = "^quickshell.*$" },
    blur_popups = true,
})

hl.layer_rule({
    match = { namespace = "^(quickshell:bar)$" },
    ignore_alpha = 0.1,
})

hl.layer_rule({
    match = { namespace = "^(quickshell:notifications:overlay|quickshell:sidebar|quickshell:popup)$" },
    no_anim = true,
})


--===============================--
-- WINDOW RULES
--===============================--

--===============================--
-- WORKSPACE WINDOW LIMITS
--===============================--

local MAX_TILED = 4
local EXCLUSIVE_WORKSPACES = { [1] = true, [2] = true, [3] = true }

local function isExclusive(wsId)
    return EXCLUSIVE_WORKSPACES[wsId] == true
end

local function tiledCount(workspace)
    local count = 0
    for _, win in ipairs(hl.get_windows({ workspace = workspace })) do
        if not win.floating then
            count = count + 1
        end
    end
    return count
end

hl.on("window.open", function(w)
    if w.floating then return end

    local ws = w.workspace
    if not ws then return end

    local limit = isExclusive(ws.id) and 1 or MAX_TILED

    if tiledCount(ws.id) <= limit then return end

    -- FIND NEXT WORKSPACE WITH ROOM
    local target = ws.id + 1
    while true do
        local targetLimit = isExclusive(target) and 1 or MAX_TILED
        local nextWs = hl.get_workspace(target)

        if not nextWs or tiledCount(target) < targetLimit then
            break
        end

        target = target + 1
    end

    hl.dispatch(hl.dsp.window.move({
        window = w,
        workspace = target
    }))
end)

--─────────────────────────────────
-- QUICKSHELL WINDOWS
--─────────────────────────────────
-- SEARCH
hl.window_rule({
    match = { title = "Quack Search" },
    float = true,
    size = "352 490",
    move = "140 42",
})

-- QWACKIFY
hl.window_rule({
    match = { title = "Qwackify" },
    float = true,
    size = "369 429",
    --border_size = 0,
    --no_blur = true,
    --no_shadow = true,
    --no_dim = true,
    move = "337 43",
})

-- QWACKIFY PLAYLIST
hl.window_rule({
    match = { title = "Qwackify Playlist" },
    float = true,
    size = "260 430",
    move = "710 41",
})

-- WEATHER
hl.window_rule({
    match = { title = "Quack Weather" },
    float = true,
    size = "323 558",
    move = "742 52",
})

-- NOTIFICATION HISTORY
hl.window_rule({
    match = { title = "Quack Notification History" },
    float = true,
    size = "521 625",
    move = "699 40",
})

-- NETWORK
hl.window_rule({
    match = { title = "Quack Network" },
    float = true,
    size = "275 424",
    move = "1444 38",
})

-- CALENDAR
hl.window_rule({
    match = { title = "Quack Calendar" },
    float = true,
    size = "267 440",
    move = "1630 42",
})

-- TRAFIKLAB
hl.window_rule({
    match = { title = "Quack TrafikLab" },
    float = true,
    size = "440 280",
    move = "1160 39",
})


--─────────────────────────────────
-- FIREFOX
hl.window_rule({
    match = { class = "^(firefox|firefox-esr)$" },
    scroll_touchpad = 0.1,
    workspace = "2",
})

--─────────────────────────────────
-- BRAVE
hl.window_rule({
    match = { class = "^(brave|brave-browser)$" },
    scroll_touchpad = 0.1,
    workspace = "2",
})

--─────────────────────────────────
-- EDITOR
hl.window_rule({
    match = { class = "^(editor|gedit|Gedut|org.gnome.TextEditor)$" },
    scroll_touchpad = 0.1,
    workspace = "3",
})

--─────────────────────────────────
-- ZIGDUCK
hl.window_rule({
    match = { title = "Zigduck" },
    float = true,
    size = "400 880",
    move = "1500 50",
})

--─────────────────────────────────
-- duckPUCK
hl.window_rule({
    match = { title = "duckPUCK" },
    float = true,
    size = "625 996",
    move = "1315 45",
})


--─────────────────────────────────
-- KITTY
hl.window_rule({
    match = { class = "kitty" },
    float = true,
    size = "1027 317",
    move = "16 758",
    fullscreen_state = "0 0",
    --workspace = "1",
})

--─────────────────────────────────
-- GHOSTTY
--hl.window_rule({
    --match = { class = "com.mitchellh.ghostty" },
    --size = "1027 317",
    --move = "16 758",
    --fullscreen_state = "0 0",
    --workspace = "1",
--})

--─────────────────────────────────
-- THUNAR
hl.window_rule({
    match = { class = "^(thunar)$" },
    -- workspace = "8",
    float = true,
    size = "584 313",
    move = "1087 753",
})


--─────────────────────────────────
-- ELEMENT
hl.window_rule({
    match = { class = "^(element-desktop)$" },
    workspace = "6",
})

--─────────────────────────────────
-- VESKTOP
hl.window_rule({
    match = { class = "^(vesktop)$" },
    workspace = "7",
})

--─────────────────────────────────
-- MPV
hl.window_rule({
    match = { class = "^(mpv)$" },
    workspace = "10",
})

--─────────────────────────────────
-- VLC
hl.window_rule({
    match = { class = "^(vlc)$" },
    workspace = "10",
})

--─────────────────────────────────
-- GNOME CALC
hl.window_rule({
    match = { class = "^(org.gnome.Calculator)$" },
    float = true,
    size = "360 490",
})


--─────────────────────────────────
-- GTK3
hl.window_rule({
    match = { class = "^(com.github.xournalpp.xournalpp)$" },
    scroll_touchpad = 0.1,
})

hl.window_rule({
    match = { class = "^(xdg-desktop-portal-gtk)$" },
    scroll_touchpad = 0.1,
})

--─────────────────────────────────
-- Qt5
hl.window_rule({
    match = { class = "^(org.prismlauncher.PrismLauncher)$" },
    scroll_touchpad = 0.1,
})

--─────────────────────────────────
-- LIBRE OFFICE
hl.window_rule({
    match = { class = "^(libreoffice.*)$" },
    scroll_touchpad = 0.1,
})

--─────────────────────────────────
-- VIRT-MANAGER
hl.window_rule({
    match = { class = "^(.virt-manager-wrapped)$" },
    scroll_touchpad = 0.1,
})



--===============================--
-- MISC
--===============================--

-- PICTURE IN PICTURE
hl.window_rule({
    match = { title = "^(Picture-in-Picture)$" },
    float = true,
    pin = true,
})


--─────────────────────────────────
-- SHARING INDICATORS BYE BYE
hl.window_rule({
    match = { title = "^(Firefox — Sharing Indicator)$" },
    workspace = "special silent",
})

hl.window_rule({
    match = { title = "^(.*is sharing (your screen|a window).)$" },
    workspace = "special silent",
})


--─────────────────────────────────
-- DON'T GO IDLE WHILE WATCHING VIDEOS
hl.window_rule({
    match = { class = "^(mpv|.+exe|celluloid)$" },
    idle_inhibit = "focus",
})


--─────────────────────────────────
-- DIM AROUND DIALOGS
hl.window_rule({
    match = { class = "^(gcr-prompter)$" },
    dim_around = true,
})

hl.window_rule({
    match = { class = "^(xdg-desktop-portal-gtk)$" },
    dim_around = true,
})

hl.window_rule({
    match = { class = "^(polkit-gnome-authentication-agent-1)$" },
    dim_around = true,
})

hl.window_rule({
    match = { class = "^(zen)$", title = "^(File Upload)$" },
    dim_around = true,
})

--─────────────────────────────────
-- XWAYLAND FIX
hl.window_rule({
    match = { xwayland = true },
    rounding = 0,
})

hl.window_rule({
    match = { class = "^(.*jetbrains.*)$", title = "^(Confirm Exit|Open Project|win424|win201|splash)$" },
    center = true,
})

hl.window_rule({
    match = { class = "^(.*jetbrains.*)$", title = "^(splash)$" },
    size = "640 400",
})
