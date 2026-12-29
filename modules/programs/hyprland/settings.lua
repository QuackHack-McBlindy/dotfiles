-- ★ ─────────────────────────────────────────────────────────────────────── ★
-- dotfiles/home/hyprland/settings.lua ⮞ https://github.com/quackhack-mcblindy/dotfiles
-- » ★ QuackHack-McBLindy.com ★ «
-- ★ ─────────────────────────────────────────────────────────────────────── ★

-- `.lua` files in this directory are imported by Nix, Hyprland is ran from `/etc/xdg/hypr`

--===============================--
-- ENVIORMENT VARIABLES
--===============================--


hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("HYPRCURSOR_THEME", cursorName)
hl.env("HYPRCURSOR_SIZE", cursorSize)
-- See https://github.com/hyprwm/contrib/issues/142
hl.env("GRIMBLAST_NO_CURSOR", "0")


--===============================--
-- ON START-UP
--===============================--

hl.on("hyprland.start", function()
	hl.exec_cmd("hyprctl setcursor " .. cursorName .. " " .. cursorSize)
	hl.exec_cmd("quickshell")
        hl.dispatch(hl.dsp.focus({ workspace = 8 }))
	hl.exec_cmd("vesktop")
        hl.dispatch(hl.dsp.focus({ workspace = 2 }))
	hl.exec_cmd("firefox-esr")
        hl.dispatch(hl.dsp.focus({ workspace = 1 }))
	hl.exec_cmd("kitty")
	hl.exec_cmd("hyprsunset -t 10000")
	hl.exec_cmd("hyprpaper --config /etc/xdg/hypr/hyprpaper.conf")
	hl.exec_cmd("hypridle --config /etc/xdg/hypr/hypridle.conf")
	hl.exec_cmd("hyprlock --config /etc/xdg/hypr/hyprlock.conf")
end)



--===============================--
-- CONFIG
--===============================--


hl.config({
	general = {
		gaps_in = 8,
		gaps_out = 20,
		border_size = 2,
		col = {
			active_border   = "rgb(2e5e3e)",
                        inactive_border = "rgba(1e3328aa)",
		},
		allow_tearing = true,
		resize_on_border = true,
	},

	decoration = {
		rounding = rounding,
		rounding_power = rounding_power,

		active_opacity     = 1.0,
		inactive_opacity   = 0.65,
		fullscreen_opacity = 1.0,

		-- dim_inactive = true,
		-- dim_strength = 0.25,

		-- blur = {
		--	enabled = true,
		--	brightness = 1.0,
		--	contrast = 1.0,
		--	noise = 0.02,
		--	vibrancy = 0.2,
		--	vibrancy_darkness = 0.5,
		--	passes = 6,
		--	size = 9,
		--	popups = true,
		--	popups_ignorealpha = 0.2,
		--},

                glow = {
                        enabled = true,
                        color = "rgba(2e5e3eaa)",
                        range = 20,
                        render_power = 3,
                },

		shadow = {
                        enabled = true,
                        color = "rgba(00000055)",
                        offset = { 0, 10 },
                        range = 30,
                        render_power = 2,
                        scale = 0.97,
		},
	},

	animations = {
		enabled = true,
	},

	group = {
		groupbar = {
			font_size = 12,
			font_weight_active = "bold",
			gradients = false,
			height = 20,
			indicator_height = 20,
			rounding = rounding,
			rounding_power = rounding_power,
			text_color = dark_text_color,
			text_color_inactive = dark_text_color_inactive,
			text_offset = -20,
			col = {
				active = dark_group_active_color,
				inactive = dark_group_inactive_color,
			},
		},
		col = {
			border_active = dark_active_border,
			border_inactive = dark_inactive_border,
		},
	},

	input = {
		kb_layout = "se",
		follow_mouse = 1,
		focus_on_close = 1,
		accel_profile = "flat",
		tablet = {
			output = "current",
		},
	},

	cursor = {
		zoom_factor = 1,
	},

	dwindle = {
		preserve_split = true,
	},

	misc = {
		bell_sound = bell_sound,
		force_default_wallpaper = 0,
		animate_mouse_windowdragging = false,
		vrr = 2,
		mouse_move_enables_dpms = true,
		key_press_enables_dpms = true,
		focus_on_activate = true,
	},

	gestures = {
		workspace_swipe_forever = true,
	},

	xwayland = {
		force_zero_scaling = true,
	},

	debug = {
		disable_logs = false,
	},
})



--===============================--
-- GESTURES
--===============================--

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({
	fingers = 4,
	direction = "left",
	action = function()
		hl.dsp.window.move({ monitor = "-1" })
	end,
})
hl.gesture({
	fingers = 4,
	direction = "right",
	action = function()
		hl.dsp.window.move({ monitor = "+1" })
	end,
})
hl.gesture({
	fingers = 4,
	direction = "pinch",
	action = function()
		hl.dsp.window.fullscreen()
	end,
})



--===============================--
-- PERMISSIONS
--===============================--

for k, v in ipairs(screencopy_perms) do
	hl.permission({ binary = v, type = "screencopy", mode = "allow" })
end
