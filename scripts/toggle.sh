#!/bin/bash

if pgrep -x waybar > /dev/null; then
    pkill -x waybar
else
    waybar &
    sleep 1
    ~/.config/waybar/scripts/autohide.sh &
fi
