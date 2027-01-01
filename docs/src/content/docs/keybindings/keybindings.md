---
title: Keybindings
description: Hyprland/QuickShell/terminal keybindings. 
---

<!-- DOCS_KEYBINDS_START -->

### **General**

<br>

<!-- KEYBINDS_START -->

| Key | Action | Options |
|-----|--------|---------|
| `SUPER + mouse:272` | `zoom(1) hl.dispatch(hl.dsp.window.drag())` | mouse=true |
| `SUPER + mouse:273` | `window.resize()` | mouse=true |
| `SUPER + ALT + mouse:272` | `window.resize()` | mouse=true |
| `SUPER + mouse:274` | `window.fullscreen()` | click=true |
| `SUPER + SHIFT + E` | `exec_cmd("pkill Hyprland")` |  |
| `SUPER + Q` | `window.close()` |  |
| `CTRL + Q` | `window.close()` |  |
| `SUPER + F` | `window.fullscreen()` |  |
| `SUPER + G` | `zoom(1) _G.launch(TERMINAL)` |  |
| `SUPER + section` | `zoom(1) launch(TERMINAL)` |  |
| `SUPER + W` | `zoom(3) launch(BROWSER)` |  |
| `SUPER + E` | `zoom(1) launch(EDITOR)` |  |
| `SUPER + SHIFT + N` | `group.next()` |  |
| `SUPER + SHIFT + P` | `group.prev()` |  |
| `SUPER + R` | `layout("togglesplit")` |  |
| `SUPER + T` | `window.float({ action = "toggle" })` |  |
| `SUPER + P` | `window.pseudo()` |  |
| `CTRL + W` | `hl.dispatch(hl.dsp.focus({ workspace = 2 })) _G.openOrMaximize(BROWSER) zoom(3)` |  |
| `CTRL + SHIFT + W` | `hl.dispatch(hl.dsp.focus({ workspace = 2 })) _G.openOrMaximize("brave") zoom(3)` |  |
| `CTRL + G` | `openOrFocus(TERMINAL) zoom(1)` |  |
| `section` | `hl.dispatch(hl.dsp.focus({ workspace = 1 })) openOrFocus(TERMINAL) zoom(2)` |  |
| `CTRL + G` | `openOrFocusVar(os.getenv("TERMINAL")) zoom(1)` |  |
| `CTRL + SHIFT + Q` | `hl.exec_cmd("qs ipc call duckbar toggleMedia") zoom(1)` |  |
| `CTRL + E` | `hl.dispatch(hl.dsp.focus({ workspace = 3 })) openOrFocus(EDITOR) zoom(4)` |  |
| `CTRL + SHIFT + Z` | `hl.exec_cmd(toggle("zigduck")) zoom(1)` |  |
| `CTRL + SHIFT + D` | `openOrFocus(FILES) zoom(3)` |  |
| `CTRL + H` | `openOrFocus(FILES) zoom(3)` |  |
| `SUPER + M` | `openOrFocus("element") zoom(2)` |  |
| `SUPER + D` | `openOrMaximize("vesktop") zoom(2)` |  |
| `SUPER + KP_Prior` | `openOrFocus("keepass") zoom(1)` |  |
| `KP_Add` | `exec_cmd("hypr-magnifier zoom-in")` | repeating=true |
| `KP_Subtract` | `exec_cmd("hypr-magnifier zoom-out")` | repeating=true |
| `SUPER + KP_Add` | `zoom(4)` | repeating=true |
| `SUPER + KP_Subtract` | `zoom(1)` | repeating=true |
| `SUPER + Escape` | `hl.exec_cmd("qs ipc call duckbar toggleWlogout")` |  |
| `SUPER + L` | `exec_cmd("hypr-magnifier set-zoom 1; hyprlock")` |  |
| `SUPER + I` | `exec_cmd("hypr-magnifier set-zoom 1; hyprlock")` |  |
| `SUPER + U` | `exec_cmd("XDG_CURRENT_DESKTOP=gnome nix-shell -p gnome-control-center --run 'gnome-control-center'")` |  |
| `SUPER + right` | `window.move({ workspace = "m+1" })` |  |
| `SUPER + left` | `window.move({ workspace = "m-1" })` |  |
| `Print` | _fn_ | locked=true |
| `SUPER + Print` | `screenshotApp("zigduck")` | locked=true |
| `SUPER + Tab` | `exec_cmd("qs ipc call overview toggle")` |  |
| `ALT_L + Tab` | `exec_cmd("qs ipc call overview toggle")` |  |
| `CTRL + SHIFT + Tab` | `exec_cmd("hyprctl dispatch cycleprev")` | repeating=true |
| `SUPER + bracketleft` | `focus({ workspace = "m-1" })` |  |
| `SUPER + bracketright` | `focus({ workspace = "m+1" })` |  |
| `SUPER + mouse_up` | `zoom(1) hl.dispatch(hl.dsp.focus({ workspace = "m-1" }))` |  |
| `SUPER + mouse_down` | `zoom(1) hl.dispatch(hl.dsp.focus({ workspace = "m+1" }))` |  |
| `SUPER + SHIFT + bracketleft` | `focus({ monitor = "l" })` |  |
| `SUPER + SHIFT + bracketright` | `focus({ monitor = "r" })` |  |
| `SUPER + SHIFT + ALT + bracketleft` | `workspace.move({ monitor = "l" })` |  |
| `SUPER + SHIFT + ALT + bracketright` | `workspace.move({ monitor = "r" })` |  |
| `SUPER + 1` | `focus({ workspace = 1 })` |  |
| `SUPER + SHIFT + 1` | `window.move({ workspace = 1 })` |  |
| `SUPER + 2` | `focus({ workspace = 2 })` |  |
| `SUPER + SHIFT + 2` | `window.move({ workspace = 2 })` |  |
| `SUPER + 3` | `focus({ workspace = 3 })` |  |
| `SUPER + SHIFT + 3` | `window.move({ workspace = 3 })` |  |
| `SUPER + 4` | `focus({ workspace = 4 })` |  |
| `SUPER + SHIFT + 4` | `window.move({ workspace = 4 })` |  |
| `SUPER + 5` | `focus({ workspace = 5 })` |  |
| `SUPER + SHIFT + 5` | `window.move({ workspace = 5 })` |  |
| `SUPER + 6` | `focus({ workspace = 6 })` |  |
| `SUPER + SHIFT + 6` | `window.move({ workspace = 6 })` |  |
| `SUPER + 7` | `focus({ workspace = 7 })` |  |
| `SUPER + SHIFT + 7` | `window.move({ workspace = 7 })` |  |
| `SUPER + 8` | `focus({ workspace = 8 })` |  |
| `SUPER + SHIFT + 8` | `window.move({ workspace = 8 })` |  |
| `SUPER + 9` | `focus({ workspace = 9 })` |  |
| `SUPER + SHIFT + 9` | `window.move({ workspace = 9 })` |  |
| `SUPER + 0` | `focus({ workspace = 10 })` |  |
| `SUPER + SHIFT + 0` | `window.move({ workspace = 10 })` |  |
| `SUPER + Space` | `local ws = hl.get_active_workspace() if not ws.has_fullscreen then hl.dispatch(hl.dsp.exec_cmd("hyprlauncher")) end` | release=true |
| `XF86AudioPlay` | `exec_cmd("playerctl play-pause")` | locked=true |
| `XF86AudioPrev` | `exec_cmd("playerctl previous")` | locked=true |
| `XF86AudioNext` | `exec_cmd("playerctl next")` | locked=true |
| `XF86AudioMute` | `exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")` | locked=true |
| `XF86AudioMicMute` | `exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")` | locked=true |
| `XF86AudioRaiseVolume` | `exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%+")` | locked=true, repeating=true |
| `XF86AudioLowerVolume` | `exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%-")` | locked=true, repeating=true |
| `SUPER + XF86AudioRaiseVolume` | `exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%-")` | locked=true, repeating=true |
| `SUPER + XF86AudioLowerVolume` | `exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%-")` | locked=true, repeating=true |

<!-- KEYBINDS_END -->

<br>

### **Kitty**

<br>

<!-- KITTY_KEYBINDS_START -->
| Key | Action |
|-----|--------|
| `ctrl+0` | `change_font_size all 0` |
| `ctrl+c` | `copy_or_interrupt` |
| `ctrl+down` | `scroll_line_down` |
| `ctrl+end` | `scroll_end` |
| `ctrl+equal` | `change_font_size all +1` |
| `ctrl+f` | `launch --location=hsplit --allow-remote-control kitty +kitten search.py @active-kitty-window-id` |
| `ctrl+home` | `scroll_home` |
| `ctrl+kp_0` | `change_font_size all 0` |
| `ctrl+kp_add` | `change_font_size all +1` |
| `ctrl+kp_subtract` | `change_font_size all -1` |
| `ctrl+minus` | `change_font_size all -1` |
| `ctrl+plus` | `change_font_size all +1` |
| `ctrl+shift+c` | `copy_selection_or_last_command_output` |
| `ctrl+underscore` | `change_font_size all -1` |
| `ctrl+up` | `scroll_line_up` |
| `ctrl+v` | `paste_from_clipboard` |
| `kitty_mod+[` | `previous_window` |
| `kitty_mod+]` | `next_window` |
| `kitty_mod+enter` | `launch --cwd=current` |
| `kitty_mod+f` | `launch --location=hsplit --allow-remote-control kitty +kitten search.py @active-kitty-window-id` |
| `kitty_mod+f5` | `reload_config` |
| `kitty_mod+left` | `previous_tab` |
| `kitty_mod+q` | `close_tab` |
| `kitty_mod+right` | `next_tab` |
| `kitty_mod+t` | `new_tab` |
| `kitty_mod+w` | `close_window` |
| `page_down` | `scroll_page_down` |
| `page_up` | `scroll_page_up` |

<!-- KITTY_KEYBINDS_END -->


<br>

<!-- DOCS_KEYBINDS_END -->

