#!/usr/bin/env bash

# Get the current layout
# current_layout=$(i3-msg -t get_tree | jq -r '.. | select(.focused? == true) | .floating')
floating_count=$(i3-msg -t get_tree | jq '[.. | select(.floating? == "user_on")] | length')

# Toggle floating state
if [ "$floating_count" -gt 0 ]; then
    i3-msg [class=".*"] floating disable
else
    i3-msg [class=".*"] floating enable
fi
