# dotfiles/home/bash_logout.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  ...
} : let
in {
  file.".bash_logout" = ''
    # 🦆 says ⮞ when leaving the console clear the screen to increase privacy
    if [ "$SHLVL" = 1 ]; then
        [ -x /usr/bin/clear_console ] && /usr/bin/clear_console -q
    fi
  '';

  }
