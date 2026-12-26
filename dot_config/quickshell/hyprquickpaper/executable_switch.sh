#!/usr/bin/env bash
WALL="${1//\\ / }"
qs -c noctalia-shell ipc call wallpaper set "$WALL" "eDP-1"
