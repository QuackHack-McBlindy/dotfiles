# dotfiles/bin/system/dev.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{ # 🦆 duck say ⮞ change sidebar shortcuts and music playlist when changing devShell
  config,
  pkgs,
  cmdHelpers,
  ...
} : let
  home = "/home/" + config.this.user.me.name;
  dotfiles = "${home}/dotfiles";

  qsForShell = {
    python312 = {
      playlist = "/Pool/python312.m3u";
      shortcuts = [
        {
          text = "DOTFILES"; icon = "󰉋"; command = "$FILES"; path = dotfiles;
          children = [
            { text = "KEYBINDS"; icon = "󰉋"; command = "$EDITOR";
              path = "${dotfiles}/home/hyprland/keybinds.lua"; children = []; }
          ];
        }
        { text = "FLAKE"; icon = "󱄅"; command = "$EDITOR";
          path = "${dotfiles}/flake.nix"; children = []; }
      ];
    };

    python38 = {
      playlist = "/Pool/python38.m3u";
      shortcuts = [
        { text = "AUDIO"; icon = "󰎆"; command = "$EDITOR";
          path = "${dotfiles}/home/hyprland/audio.lua"; children = []; }
        { text = "FLAKE"; icon = "󱄅"; command = "$EDITOR";
          path = "${dotfiles}/flake.nix"; children = []; }
      ];
    };

    default = {
      playlist = config.qs.playlist;
      shortcuts = [
        { text = "DOTFILES"; icon = "󰉋"; command = "$FILES"; path = dotfiles;
          children = []; }
        { text = "FLAKE"; icon = "󱄅"; command = "$EDITOR";
          path = "${dotfiles}/flake.nix"; children = []; }
      ];
    };
  };
in {
  yo.scripts.dev = {
    description = "Start development enviorment with local flake inputs";
    category = "🖥️ System Management";
#    aliases = [ "" ];
    parameters = [
      { name = "devShell"; description = "Development enviorment to open"; optional = false; default = "python312"; }
      { name = "list"; description = "List all dev shells"; optional = true; type = "bool"; }
    ];
    code = ''
      ${cmdHelpers}

      if [ "$list" = "true" ]; then
        ls "${config.this.user.me.dotfilesDir}"/devShells
        exit 0
      fi


      SHORTCUT_CFG="$HOME/.config/quickshell/shortcut-config.json"
      MEDIA_CFG="$HOME/.config/quickshell/media-config.json"

      [ -f "$SHORTCUT_CFG" ] || echo '{"shortcuts":[]}'       > "$SHORTCUT_CFG"
      [ -f "$MEDIA_CFG"   ] || echo '{"defaultPlaylist":""}'  > "$MEDIA_CFG"

      QS_MAP='${builtins.toJSON qsForShell}'
      QS_ENTRY=$(printf '%s' "$QS_MAP" \
        | ${pkgs.jq}/bin/jq -c --arg s "$devShell" '.[$s] // .default // empty')

      if [ -n "$QS_ENTRY" ]; then

        SC_JSON=$(printf '%s' "$QS_ENTRY" | ${pkgs.jq}/bin/jq -c '.shortcuts // empty')
        if [ -n "$SC_JSON" ]; then
          ${pkgs.jq}/bin/jq --argjson s "$SC_JSON" '.shortcuts = $s' "$SHORTCUT_CFG" \
            > "$SHORTCUT_CFG.tmp" && mv "$SHORTCUT_CFG.tmp" "$SHORTCUT_CFG"
        fi

        PL=$(printf '%s' "$QS_ENTRY" | ${pkgs.jq}/bin/jq -r '.playlist // empty')
        if [ -n "$PL" ]; then
          ${pkgs.jq}/bin/jq --arg p "$PL" '.defaultPlaylist = $p' "$MEDIA_CFG" \
            > "$MEDIA_CFG.tmp" && mv "$MEDIA_CFG.tmp" "$MEDIA_CFG"
        fi
      fi


      nix develop ${config.this.user.me.dotfilesDir}#"$devShell"
    '';

  };}
