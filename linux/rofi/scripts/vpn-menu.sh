#!/usr/bin/env bash

CONFIGS=($(find /etc/wireguard -maxdepth 1 -type f -name "*.conf" -exec basename {} .conf \;))

if [ ${#CONFIGS[@]} -eq 1 ]; then
  ~/.local/bin/vpn-toggle.sh "${CONFIGS[0]}"
else
  SELECTED=$(printf "%s\n" "${CONFIGS[@]}" | rofi -dmenu -p "Select VPN")

  if [ -n "$SELECTED" ]; then
    ~/.local/bin/vpn-toggle.sh "$SELECTED"
  fi
fi
