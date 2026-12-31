#!/usr/bin/env bash

VISIBLE=false

pkill -USR1 -x waybar

while pgrep -x waybar >/dev/null; do
    sleep 0.15

    read -r x y < <(hyprctl cursorpos)

    [[ "$y" =~ ^[0-9]+$ ]] || continue

    if (( y <= 2 )) && [[ "$VISIBLE" == false ]]; then
        pkill -USR2 -x waybar
        VISIBLE=true

    elif (( y > 35 )) && [[ "$VISIBLE" == true ]]; then
        pkill -USR1 -x waybar
        VISIBLE=false
    fi
done