#!/usr/bin/env bash

set -euo pipefail

WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

CACHE_DIR="$HOME/.cache/wallcache"

# Create cache dir if not exists
[ -d "$CACHE_DIR" ] || mkdir -p "$CACHE_DIR"

# Get focused monitor
focused_monitor=$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')

# Get monitor width and DPI
monitor_width=$(hyprctl monitors -j | jq -r --arg mon "$focused_monitor" '.[] | select(.name == $mon) | .width')
scale_factor=$(hyprctl monitors -j | jq -r --arg mon "$focused_monitor" '.[] | select(.name == $mon) | .scale')

# Calculate icon size
icon_size=$(echo "scale=2; ($monitor_width * 14) / ($scale_factor * 96)" | bc)
rofi_override="element-icon{size:${icon_size}px;}"
rofi_command="rofi -i -show -dmenu -theme $HOME/.config/rofi/applets/wallpaper-select.rasi -theme-str $rofi_override"

# Detect number of cores and set a sensible number of jobs
get_optimal_jobs() {
    local cores=$(nproc)
    (( cores <= 2 )) && echo 2 || echo $(( (cores > 4) ? 4 : cores-1 ))
}

PARALLEL_JOBS=$(get_optimal_jobs)

process_image() {
    local imagen="$1"
    local nombre_archivo=$(basename "$imagen")
    local cache_file="${CACHE_DIR}/${nombre_archivo}"
    local md5_file="${CACHE_DIR}/.${nombre_archivo}.md5"
    local lock_file="${CACHE_DIR}/.lock_${nombre_archivo}"

    local current_md5=$(xxh64sum "$imagen" | cut -d' ' -f1)

    (
        flock -x 200
        if [ ! -f "$cache_file" ] || [ ! -f "$md5_file" ] || [ "$current_md5" != "$(cat "$md5_file" 2>/dev/null)" ]; then
            magick "$imagen" -resize 500x500^ -gravity center -extent 500x500 "$cache_file"
            echo "$current_md5" > "$md5_file"
        fi
        # Clean the lock file after processing
        rm -f "$lock_file"
    ) 200>"$lock_file"
}

# Export variables & functions
export -f process_image
export WALLPAPER_DIR CACHE_DIR

# Clean old locks before starting
rm -f "${CACHE_DIR}"/.lock_* 2>/dev/null || true

# Process files in parallel
find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.jpeg" -o -name "*.png" -o -name "*.gif" \) -print0 | \
    xargs -0 -P "$PARALLEL_JOBS" -I {} bash -c 'process_image "{}"'

# Clean orphaned cache files and their locks
for cached in "$CACHE_DIR"/*; do
    [ -f "$cached" ] || continue
    original="${WALLPAPER_DIR}/$(basename "$cached")"
    if [ ! -f "$original" ]; then
        nombre_archivo=$(basename "$cached")
        rm -f "$cached" \
            "${CACHE_DIR}/.${nombre_archivo}.md5" \
            "${CACHE_DIR}/.lock_${nombre_archivo}"
    fi
done

# Clean any remaining lock files
rm -f "${CACHE_DIR}"/.lock_* 2>/dev/null || true

# Check if rofi is already running
if pidof rofi > /dev/null; then
  pkill rofi
fi

# Launch rofi
WALLPAPER=$(find "${WALLPAPER_DIR}" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.gif" \) -print0 |
    xargs -0 basename -a |
    LC_ALL=C sort -V |
    while IFS= read -r A; do
        if [[ "$A" =~ \.gif$ ]]; then
            printf "%s\n" "$A"  # Handle gifs by showing only file name
        else
            printf '%s\x00icon\x1f%s/%s\n' "$A" "${CACHE_DIR}" "$A"  # Non-gif files with icon convention
        fi
    done | $rofi_command)

# Set wallpaper and generate colors\
WALLPAPER_PATH="${WALLPAPER_DIR}/${WALLPAPER}"

awww img "$WALLPAPER_PATH" \
        --transition-type grow \
        --transition-duration 2 \
        --transition-fps 120 &
        
matugen image "$WALLPAPER_PATH" -m "dark" --source-color-index 0 &&
~/.config/hypr/scripts/starship-update.sh

