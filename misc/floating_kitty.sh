#!/usr/bin/env bash

kitty_scratchpad() {
    local window_class="kitty-scratchpad"
    local window
    local window_id
    local focused
    local visible

    # Find the scratchpad terminal
    window=$(i3-msg -t get_tree | jq -c \
        --arg class "$window_class" '
        first(
            recurse(.nodes[]?, .floating_nodes[]?)
            | select(.window_properties.class? == $class)
            | {id, focused, visible}
        ) // empty
    ')

    # Terminal does not exist: launch it
    if [[ -z "$window" ]]; then
        kitty --class "$window_class" --override background_opacity=1.0 &
        return
    fi

    window_id=$(jq -r '.id' <<< "$window")
    focused=$(jq -r '.focused' <<< "$window")
    visible=$(jq -r '.visible' <<< "$window")

    if [[ "$focused" == "true" ]]; then
        # Terminal is focused: hide it
        i3-msg "[con_id=$window_id] move scratchpad"

    elif [[ "$visible" == "true" ]]; then
        # Terminal is visible but unfocused: focus it
        i3-msg "[con_id=$window_id] focus"

    else
        # Terminal is hidden: summon and focus it
        i3-msg "[con_id=$window_id] scratchpad show"
        i3-msg "[con_id=$window_id] focus"
    fi
}

# Function dispatcher
case "${1:-}" in
    kitty_scratchpad)
        kitty_scratchpad
        ;;
esac
