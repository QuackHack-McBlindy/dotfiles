{
  config,
  lib,
  ...
} : {

    file.".config/ghostty/config" = ''
      background = #000000
      clipboard-read = allow
      clipboard-write = allow
      cursor-color = #FFFFFF
      cursor-style = bar
      font-family = FiraCode Nerd Font
      font-family = Noto Sans Mono CJK JP
      font-feature = -liga
      font-feature = -dlig
      font-feature = -calt
      font-size = 28
      foreground = #66FF66

      # only used for screensaver.
      # kill with anykey
      keybind = a=quit
      keybind = b=quit
      keybind = c=quit
      keybind = d=quit
      keybind = d=quit
      keybind = f=quit
      keybind = g=quit
      keybind = h=quit
      keybind = i=quit
      keybind = j=quit
      keybind = k=quit
      keybind = l=quit
      keybind = m=quit
      keybind = n=quit
      keybind = o=quit
      keybind = p=quit
      keybind = q=quit
      keybind = x=quit
      keybind = y=quit
      keybind = z=quit
      keybind = ctrl+q=close_all_windows


      mouse-scroll-multiplier = 2
      unfocused-split-opacity = 0.960000
      window-theme = dark
      confirm-close-surface = false
      # quit-after-last-window-closed=true
    '';

    file.".config/ghostty/themes/catppucin-mocka" = ''
      background = 1e1e2e
      cursor-color = f5e0dc
      foreground = cdd6f4
      palette = 0=#45475a
      palette = 1=#f38ba8
      palette = 2=#a6e3a1
      palette = 3=#f9e2af
      palette = 4=#89b4fa
      palette = 5=#f5c2e7
      palette = 6=#94e2d5
      palette = 7=#bac2de
      palette = 8=#585b70
      palette = 9=#f38ba8
      palette = 10=#a6e3a1
      palette = 11=#f9e2af
      palette = 12=#89b4fa
      palette = 13=#f5c2e7
      palette = 14=#94e2d5
      palette = 15=#a6adc8
      selection-background = 353749
      selection-foreground = cdd6f4
    '';

  }
