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
in {
  yo.scripts.vpn = {
    description =  "Toggle WireGuard sate/config.";
    category = "🌐 Networking";
    parameters = [
      { name = "mode"; description = "up/down"; type = "string"; default = "up";
        values = [ "up" "down" ]; }
      { name = "type"; description = "home/hide"; optional = false; default = "hide";
        values = [ "home" "hide" ]; }
    ];
    code = ''
      MODE=$mode
      TYPE=$type

      CONFIG="/home/wgUser/$TYPE.conf"


      STATE_DIR="''${XDG_STATE_HOME:-$HOME/.local/state}/wireguard"
      STATE_FILE="$STATE_DIR/state.json"

      case "$MODE" in
        up)
          sudo ${wgQuick} up "$CONFIG"
          ;;
        down)
          sudo ${wgQuick} down "$CONFIG"
          ;;
      esac


      mkdir -p "$STATE_DIR"
      if ip link show type wireguard 2>/dev/null | grep -q wireguard; then
        printf '{"text":"","alt":"up","tooltip":"VPN Connected (%s)"}\n' "$TYPE" > "$STATE_FILE"
      else
        printf '{"text":"","alt":"down","tooltip":"VPN Disconnected"}\n' > "$STATE_FILE"
      fi

      curl icanhazip.com
    '';

  };}
