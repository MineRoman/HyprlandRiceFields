#!/bin/bash

# Define paths
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Sync files
cp -r ~/.config/hypr/ "$REPO_DIR/hypr"
cp -r ~/.config/kitty/ "$REPO_DIR/kitty"
cp -r ~/.config/matugen/ "$REPO_DIR/matugen"
cp -r ~/.config/rofi/ "$REPO_DIR/rofi"
cp -r ~/.config/waybar/ "$REPO_DIR/waybar"

