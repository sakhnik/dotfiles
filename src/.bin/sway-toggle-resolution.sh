#!/bin/bash

if swaymsg -t get_outputs | jq -e \
    '.[] | select(.name == "eDP-1") | .current_mode.width == 2880' >/dev/null; then
    swaymsg output eDP-1 mode 1920x1080
else
    swaymsg output eDP-1 mode 2880x1620
fi
