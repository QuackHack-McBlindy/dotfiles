{
  config,
  lib,
  pkgs,
  ...
}: {
  config = lib.mkIf (lib.elem "hypr" config.this.host.modules.programs) {
    environment.systemPackages = with pkgs; [
      hyprland
      hyprland-guiutils
      jq
      (writeShellScriptBin "focus_or_exec" ''
        #!/usr/bin/env bash
        set -euo pipefail
        CLASS="$1"; shift
        CMD="$*"
        if hyprctl clients -j \
             | jq -e --arg c "$CLASS" '.[] | select(.class == $c)' >/dev/null; then
          hyprctl dispatch focuswindow "class:^${CLASS}$"
        else
          hyprctl dispatch exec "$CMD"
        fi
      '')
    ];

    programs = {
      hyprland = {
        enable = true;
        xwayland.enable = true;
        withUWSM = true;
      };
      hyprlock.enable = true;
    };

    services = {
      hypridle.enable = true;
    };


    file.".config/hypr/hyprland.conf" = ''
      $TERMINAL         = ghostty
      $TERMINAL_CLASS   = com.mitchellh.ghostty
      $BROWSER          = firefox-esr
      $BROWSER_CLASS    = firefox-esr
      $FILE_MANAGER       = thunar
      $FILE_MANAGER_CLASS = thunar
      $DOTFILES         = ~/dotfiles
      $FOCUS_OR_EXEC    = focus_or_exec

      # app-launching binds: focus existing, else launch
      bind = ,          section, exec, $FOCUS_OR_EXEC $TERMINAL_CLASS $TERMINAL
      bind = CTRL,      W,       exec, $FOCUS_OR_EXEC $BROWSER_CLASS $BROWSER
      bind = CTRL,      E,       exec, $FOCUS_OR_EXEC $BROWSER_CLASS $BROWSER https://proton.me
      bind = CTRL,      H,       exec, $FOCUS_OR_EXEC $FILE_MANAGER_CLASS $FILE_MANAGER $HOME
      bind = CTRL SHIFT,D,       exec, $FOCUS_OR_EXEC $FILE_MANAGER_CLASS $FILE_MANAGER $DOTFILES

      # non-app binds
      bind = CTRL, Q, killactive,

      # magnifier
      # Toggle the full‑screen magnifier overlay
      bind = , KP_Add, exec, magctl toggle

      # Quick compositor‑level zoom (works even when the overlay is off)
      bind = , KP_Add,      exec, magctl zoom-in
      bind = , KP_Subtract, exec, magctl zoom-out
      bind = SUPER, KP_Add,      exec, magctl zoom-in
      bind = SUPER, KP_Subtract, exec, magctl zoom-out

      # Reset to 1× (when Super is held, this gives you a “1× peek”)
      bind = SUPER, KP_0, exec, magctl reset

      # Follow focus (turn on once at login, or toggle with a key)
      bind = , F12, exec, magctl follow-focus-on
      bind = , F11, exec, magctl follow-focus-off

      bind = SUPER, Tab, cyclenext,
      bind = SUPER SHIFT, Tab, cyclenext, prev


      windowrulev2 = maximize, class:.*

      # Terminal always on second monitor (workspace 2 → DP-2).
      # `hyprctl monitors`. 
      workspace    = 2, monitor:DP-2
      windowrulev2 = workspace 2 silent, class:^(com\.mitchellh\.ghostty)$
    '';

  };}
