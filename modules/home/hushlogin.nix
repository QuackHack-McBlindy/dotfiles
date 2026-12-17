# dotfiles/home/hushlogin.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  ...
} : let
in {
  file.".hushlogin" = ''
    # 🦆 says ⮞ The mere presence of this file in the home directory disables the system copyright notice, the date and time of the last login, the message of the day as well as other information that may otherwise appear on login.
  '';

  }
