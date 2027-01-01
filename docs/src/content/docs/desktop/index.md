---
title: Desktop
description: Desktop configuration.
---


<!-- DOCS_DESKTOP_START -->


<a id="toc-screenshots"></a>
### **Screenshots**

<div align="center">
  <strong>Lockscreen</strong>
  <img src="https://raw.githubusercontent.com/QuackHack-McBlindy/dotfiles/main/home/.config/Screenshots/docs/locked.png" alt="Hyprlock" width="%50">
</div><br><br><br>

<div align="center">
  <strong>Desktop</strong>
  <img src="https://raw.githubusercontent.com/QuackHack-McBlindy/dotfiles/main/home/.config/Screenshots/docs/desktop.png" alt="Desktop" width="%50">
</div><br><br><br>

<div align="center">
  <strong>Overview</strong>
  <img src="https://raw.githubusercontent.com/QuackHack-McBlindy/dotfiles/main/home/.config/Screenshots/docs/overview.png" alt="Workspaces Overview" width="%50">
</div><br><br><br>

<div align="center">
  <strong>Screensaver</strong>
  <img src="https://raw.githubusercontent.com/QuackHack-McBlindy/dotfiles/main/home/.config/Screenshots/docs/screensaver.png" alt="Screensaver" width="%50">
</div><br><br><br>

<div align="center">
  <strong>Wlogout</strong>
  <img src="https://raw.githubusercontent.com/QuackHack-McBlindy/dotfiles/main/home/.config/Screenshots/docs/wlogout.png" alt="Power off menu" width="%50">
</div><br><br>


<a id="toc-stack"></a>
### **Stack**

| Layer | Use |
|---|---|
| Display Protocol | Wayland |
| Login Manager | Greetd |
| Compositor / WM | Hyprland |
| Bar / Panel | QuickShell |
| Terminal Emulator | Kitty |
| Shell | Bash |
| Launcher | Hyprlauncher |
| Notifications | DBus |
| File Manager | Thunar |
| Editor | Nano |
| Networking | NetworkManager / WireGuard |
| Lock Screen | Hyprlock |
| Wallpaper | Hyprpaper |
| Prompt | Starship |


<br>


<a id="toc-quickshell"></a>
### **QuickShell**

QuickShell is used for top bar, widgets and different dialog windows and display overlays.<br>
It provides quick access to workspaces overview, persistent desktop notifications, fzf search, weather, WiFi, smart home devices, public transportation schedules and more.<br>

A left-side panel for shortcuts that changes with my devShell with configurable opacity.<br> 

For a more complete feature list, see the QuickShell <a href="home/.config/quickshell/README.md">README</a>.<br>


<!-- QUICKSHELL_START -->

```markdown
📁 dotfiles/home/.config/quickshell/
├── shell.qml
├── 📁 components/
│   ├── AudioControl.qml
│   ├── BrightnessControl.qml
│   ├── CalendarControl.qml
│   ├── LogoutButton.qml
│   ├── MediaPlayerPopup.qml
│   ├── NetworkControl.qml
│   ├── NotificationCenter.qml
│   ├── OverviewLogic.js
│   ├── PlaylistWindow.qml
│   ├── SearchResults.qml
│   ├── TransportWindow.qml
│   ├── WeatherControl.qml
│   ├── WeatherStatTile.qml
│   ├── WorkspaceButton.qml
│   └── WorkspaceOverview.qml
├── 📁 icons/
├── 📁 modules/
│   ├── DuckBar.qml
│   ├── ShortcutBar.qml
│   └── WLogout.qml
└── 📁 scripts/
    ├── calendar-ics-manager
    ├── connect-wifi.py
    └── overview-capture.sh
```

<!-- QUICKSHELL_END -->



<br>

<a id="toc-hyprland"></a>
### **Hyprland**

My Hyprland Lua configuration files can be found at [modules/programs/hyprland/](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/modules/programs/hyprland).<br>

The Nix part of the Hyprland configuration is at [modules/programs/hyprland.nix](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/modules/programs/hyprland.nix).<br>
An Lua validation check is performed from here on every system rebuild.<br>

<!-- HYPRLAND_START -->

```markdown
📁 dotfiles/modules/home/hyprland/
├── animations.lua
├── gaps.lua
├── hyprland.lua
├── keybinds.lua
├── rules.lua
└── settings.lua
```
<!-- HYPRLAND_END -->

<!-- DOCS_DESKTOP_END -->
