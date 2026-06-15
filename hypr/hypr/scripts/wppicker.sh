\#!/usr/bin/env bash

set -euo pipefail

WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

WALLPAPER=$(find "$WALLPAPER_DIR" -type f \
    \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) |
    sort |
    rofi -dmenu -i -p "Select wallpaper")

[ -z "$WALLPAPER" ] && exit 0

# Set wallpaper and generate colors
matugen image --source-color-index 0 "$WALLPAPER" &
awww img "$WALLPAPER" \
        --transition-type grow \
        --transition-duration 2 \
        --transition-fps 120

