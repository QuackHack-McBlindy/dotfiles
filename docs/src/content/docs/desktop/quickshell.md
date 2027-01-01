---
title: QuickShell
description: Top-bar, side-bar, widgets, panels and integrations.
---
 
**Source:** `home/.config/quickshell`  


QML files are symlinked into users home directory and that's where it's being run from.


<br>

<!--- QUICKSHELL_START --->
```nix
# **QuickShell**

These QML files are symlinked to `~/.config/quickshell/`.<br>


## **Features**

- Persistent DBus notifications history.
- Media player.
- Calendar.
- Weather.
- Workspaces & Overview.
- Fuzzy searching from top bar.
- Speaker / Microphone / Blue light filter control.
- VPN toggle and WiFi connection panel.
- Search local transportation schedules.
- Shortcuts side panel.
- Colorcoded WLogout.


## **DuckBar (top bar)**

The panel entry point is `shell.qml`.<br> 


### Runtime dependencies

The panel expects these commands to be available in `PATH`:<br>

- `quickshell` / `qs`
- `hyprctl`, `hyprlauncher`
- `fd`, `fzf`, `xdg-open`
- `wpctl` (WirePlumber), `nmcli`, `nm-connection-editor`
- `brightnessctl`, `hyprsunset`
- `curl` (weather lookup through wttr.in)
- `gnome-calendar`, `zenity` (calendar and ICS file picker)
- `mpv` (notification sound playback), `playerctl`, `cava` 
- Existing optional DuckBar commands: `yo`, `duckPUCK`, `zigduck-cli`, `zigduck-qt`, `jq`


## **ShortcutsBar (left-side panel)**

This is an optional panel that's opened via the top bar and configured via json.<br>
```
<!--- QUICKSHELL_END --->

<br>

