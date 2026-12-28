#!/usr/bin/env bash
# Pick a wallpaper via Noctalia (which regenerates its own palette from it),
# then run pywal on the same image so hypr/ghostty/rofi/hyprlock/nvim follow.
# Usage: set-wallpaper.sh [path]   (no arg = random from Noctalia's directory)

if [[ -n "$1" ]]; then
    noctalia msg wallpaper-set "$(realpath "$1")"
else
    noctalia msg wallpaper-random
fi

WALLPAPER=$(noctalia msg wallpaper-get)
[[ -f "$WALLPAPER" ]] || { echo "could not resolve wallpaper: $WALLPAPER" >&2; exit 1; }

# -n: don't let pywal set the wallpaper itself; Noctalia owns that now.
wal -i "$WALLPAPER" -n -q --backend "schemer2"

hyprctl reload
