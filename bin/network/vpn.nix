# dotfiles/bin/network/vpn.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  self,
  lib,
  config,
  pkgs,
  ...
} : let
  wgQuick = "${pkgs.wireguard-tools}/bin/wg-quick";
  ip = "${pkgs.iproute2}/bin/ip";
in {
  yo.scripts.vpn = {
    description =  "Toggle WireGuard sate/config.";
    category = "🌐 Networking";
    parameters = [
      { name = "mode";   description = "up/down or toggle";   default = "toggle";
        values = [ "up" "down" "toggle" ]; }
      { name = "type";   description = "home/hide"; optional = true; default = "hide";
        values = [ "home" "hide" ]; }
    ];
    code = ''
      MODE=$mode
      TYPE=$type
      TOGGLE=$toggle

      CONFIG="/home/wgUser/$TYPE.conf"


      case "$MODE" in
        up)
          sudo ${wgQuick} up "$CONFIG"
          ;;
        down)
          if pgrep -fi transmission >/dev/null; then
            notify-send "Transmission running!"
          else
            sudo ${wgQuick} down "$CONFIG"
          fi
          ;;
        toggle)
          if ${ip} -o link show type wireguard 2>/dev/null | grep -q .; then
            if pgrep -fi transmission >/dev/null; then
              notify-send "Transmission running!"
            else
              sudo ${wgQuick} down "$CONFIG"
            fi
          else
            sudo ${wgQuick} up "$CONFIG"
          fi
          ;;
      esac


      curl icanhazip.com
    '';

  };}
