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

-- FIREFOX
hl.window_rule({
    match = { class = "^(firefox|firefox-esr)$" },
    opacity = "1.0 0.80",
    scroll_touchpad = 0.1,
})


--─────────────────────────────────
-- ZIGDUCK
hl.window_rule({
    match = { class = "^(com.quackhack-mcblindy.zigduck)$" },
    float = true,
    size = "400 880",
    move = "1500, 50",
})

--─────────────────────────────────
-- GHOSTTY
hl.window_rule({
    match = { class = "^(com.mitchellh.ghostty)$" },
    workspace = "9",
})

--─────────────────────────────────
-- THUNAR
hl.window_rule({
    match = { class = "^(thunar)$" },
    workspace = "8",
})

--─────────────────────────────────
-- GNOME CALC
hl.window_rule({
    match = { class = "^(org.gnome.Calculator)$" },
    float = true,
    size = "360 490",
    opacity = "0.9 0.85",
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
