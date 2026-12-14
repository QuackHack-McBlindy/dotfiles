#!/usr/bin/env bash
if ip link show type wireguard 2>/dev/null | grep -q "wireguard"; then
  echo '{"text": "", "alt": "up", "tooltip": "VPN Connected"}'
else
  echo '{"text": "", "alt": "down", "tooltip": "VPN Disconnected"}'
fi
