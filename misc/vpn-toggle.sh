#!/usr/bin/env bash

CONFIG="$1"

if [[ -z "$CONFIG" ]]; then
  dunstify "WireGuard Toggle" "No configuration specified!" -u critical
  exit 1
fi

STATUS=$(sudo wg show "$CONFIG" 2>/dev/null | grep interface)

if [ -z "$STATUS" ]; then
  sudo wg-quick up "$CONFIG" && dunstify "WireGuard" "󰌾 $CONFIG Connected" -u normal
else
  sudo wg-quick down "$CONFIG" && dunstify "WireGuard" "󰿆 $CONFIG Disconnected" -u normal
fi
