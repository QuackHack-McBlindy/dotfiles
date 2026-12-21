# dotfiles/modules/programs/quickshell.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
# ★ ─────────────────────────────────────────────────────────────────────── ★
{ # 🦆 duck say ⮞ QuickShell
  config,
  lib,
  inputs,
  pkgs,
  ...
}: let

in {
  config = lib.mkIf (lib.elem "hypr" config.this.host.modules.programs) {



  };}
