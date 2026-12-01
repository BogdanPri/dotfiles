#!/usr/bin/env bash

# Function to set the theme
# Usage: set_theme <theme_name>

set_theme() {
    local theme_name="$1"

    gsettings set org.gnome.desktop.interface gtk-theme "$theme_name"
    gsettings set org.gnome.desktop.wm.preferences theme "$theme_name"

    echo "Theme set to $theme_name"
}
