#!/usr/bin/env bash

# Exit if already locked so hypridle doesn't spawn a duplicate mpvpaper
pidof hyprlock >/dev/null && exit 0

VIDEO=$(grep -E '^\$lock_wallpaper\s*=' ~/.config/hypr/wallpaper.conf | cut -d'=' -f2- | xargs)

LIBVA_DRIVER_NAME=iHD \
__EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/50_mesa.json \
mpvpaper -l overlay -o "no-config load-scripts=no no-audio no-sub loop hwdec=vaapi" eDP-1 "$VIDEO" &
MPV_PID=$!

sleep 1

hyprlock

kill "$MPV_PID" 2>/dev/null
