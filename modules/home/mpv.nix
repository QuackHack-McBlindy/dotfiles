# dotfiles/home/mpv.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  ...
} : let
in {
  file.".mpv/config" = ''
    af-add=scaletempo
    save-position-on-quit
    keep-open
    hwdec=auto-safe
    vo=gpu
    gpu-context=wayland

  '';}
