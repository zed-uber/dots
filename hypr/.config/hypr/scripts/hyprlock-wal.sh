#!/usr/bin/env bash

CACHE="$HOME/.cache/wal"

WALLPAPER=$(cat "$CACHE/wal" 2>/dev/null)
[[ -z "$WALLPAPER" ]] && WALLPAPER="$HOME/Pictures/wallpapers/i4ulncmrre021.jpg"

mapfile -t COLORS < <(grep -o '#[0-9a-fA-F]*' "$CACHE/colors" 2>/dev/null)

C0="${COLORS[0]:-#0c191b}"   # background
C1="${COLORS[1]:-#B18C81}"   # red / fail
C2="${COLORS[2]:-#BBD1E2}"   # green / check
C4="${COLORS[4]:-#A0B3C9}"   # accent / border
C7="${COLORS[7]:-#c2c5c6}"   # foreground
C8="${COLORS[8]:-#98A3B8}"   # dim foreground

cat > /tmp/hyprlock-wal.conf <<EOF
background {
    monitor     =
    path        = $WALLPAPER
    blur_passes = 3
    blur_size   = 7
    brightness  = 0.7
}

input-field {
    monitor  =
    size     = 280, 52
    halign   = center
    valign   = center
    position = 0, -80

    outline_thickness = 3
    dots_size         = 0.3
    dots_spacing      = 0.2
    dots_center       = true

    outer_color  = rgb(${C4#\#})
    inner_color  = rgba(${C0#\#}cc)
    font_color   = rgb(${C7#\#})
    check_color  = rgb(${C2#\#})
    fail_color   = rgb(${C1#\#})

    placeholder_text = <i>password</i>
    fail_text        = <i>\$FAIL (\$ATTEMPTS)</i>

    rounding = 10
}

label {
    monitor  =
    halign   = center
    valign   = center
    position = 0, 80

    text        = cmd[update:1000] echo "<span font='48'>\$(date +'%H:%M')</span>"
    color       = rgba(${C7#\#}ff)
    font_family = monospace
}

label {
    monitor  =
    halign   = center
    valign   = center
    position = 0, 20

    text        = cmd[update:60000] echo "\$(date +'%A, %B %-d')"
    color       = rgba(${C8#\#}cc)
    font_size   = 16
    font_family = monospace
}
EOF

exec hyprlock --config /tmp/hyprlock-wal.conf
