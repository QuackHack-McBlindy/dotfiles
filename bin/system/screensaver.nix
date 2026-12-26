# dotfiles/bin/system/screensaver.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{ # 🦆 duck say ⮞ Screensaver
  self,
  config,
  pkgs,
  cmdHelpers,
  ...
} : let

in {
  yo.scripts = {
    screensaver = {
      description = "Start screensaver (Matrix theme)";
      category = "🖥️ System Management";

      code = ''
        ${cmdHelpers}

        GHOSTTY="$(command -v ghostty 2>/dev/null || true)"
        CMATRIX="$(command -v cmatrix 2>/dev/null || true)"
        MAGNIFIER="$(command -v hypr-magnifier 2>/dev/null || true)"

        if [ -n "$GHOSTTY" ];   then dt_info "[ok]   ghostty        -> $GHOSTTY";   else dt_info "[MISS] ghostty        (not in PATH)"; fi
        if [ -n "$CMATRIX" ];   then dt_info "[ok]   cmatrix        -> $CMATRIX";   else dt_info "[MISS] cmatrix        (not in PATH)"; fi
        if [ -n "$MAGNIFIER" ]; then dt_info "[ok]   hypr-magnifier -> $MAGNIFIER"; else dt_info "[MISS] hypr-magnifier (not in PATH)"; fi

        if [ -z "$GHOSTTY" ] || [ -z "$CMATRIX" ]; then
          dt_error "aborting: required binary missing (ghostty=''${GHOSTTY:-<none>}', cmatrix=''${CMATRIX:-<none>}')"
          exit 127
        fi

        if [ -n "$MAGNIFIER" ]; then
          "$MAGNIFIER" set-zoom 1
          rc=$?
        else
          dt_error "skipped (hypr-magnifier not installed)"
        fi

        "$GHOSTTY" \
            --gtk-single-instance=false \
            --fullscreen=true \
            --title=matrix-screensaver \
            -e "$CMATRIX" -ba

      '';
    };

  };}
