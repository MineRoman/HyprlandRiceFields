#!/bin/bash

# Define paths
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Sync files
cp -r ~/.config/hypr/ "$REPO_DIR"
cp -r ~/.config/kitty/ "$REPO_DIR"
cp -r ~/.config/matugen/ "$REPO_DIR"
cp -r ~/.config/rofi/ "$REPO_DIR"
cp -r ~/.config/waybar/ "$REPO_DIR"

