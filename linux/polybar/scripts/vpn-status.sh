#!/usr/bin/env bash

CONFIGS=($(find /etc/wireguard -maxdepth 1 -type f -name "*.conf" -exec basename {} .conf \;))
ACTIVE=""

for CONFIG in "${CONFIGS[@]}"; do
    STATUS=$(sudo wg show "$CONFIG" 2>/dev/null | grep interface)
    if [ -n "$STATUS" ]; then
        ACTIVE="$CONFIG"
        break
    fi
done

if [ -n "$ACTIVE" ]; then
    echo "%{F#00FF00} $ACTIVE%{F-}"
else
    echo "%{F#888888}%{F-}"
fi
