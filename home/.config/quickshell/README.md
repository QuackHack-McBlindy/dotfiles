# **QuickShell**

Quickshell configuration for Hyprland.

## DuckBar

The panel entry point is `shell.qml`.

### Runtime dependencies

The panel expects these commands to be available in `PATH`:

- `quickshell` / `qs`
- `hyprctl`, `hyprlauncher`
- `fd`, `fzf`, `xdg-open`
- `wpctl` (WirePlumber), `nmcli`, `nm-connection-editor`
- `brightnessctl`, `hyprsunset`
- `curl` (weather lookup through wttr.in)
- `gnome-calendar`, `zenity` (calendar and ICS file picker)
- `makoctl`, `playerctl`, `wlogout`
- Existing optional DuckBar commands: `yo`, `duckPUCK`, `zigduck-cli`, `zigduck-qt`, `jq`

Some indicators are optional, if a command is absent, its status may show as unavailable.


### Calendar files

The calendar menu opens GNOME Calendar, imports an `.ics` file by copying it to
`~/Documents/Calendar/ICS` (or `$XDG_DOCUMENTS_DIR/Calendar/ICS`) and opening
the copied file with the system's default handler, or opens that folder. Whether
the desktop calendar app imports the file automatically depends on the installed
ICS handler; this is not the same as subscribing to a remote calendar URL.
