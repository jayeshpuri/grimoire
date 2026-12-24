#!/usr/bin/env bash

BAT=$(ls -d /sys/class/power_supply/BAT* 2>/dev/null | head -n 1)
[ -z "$BAT" ] && exit 1

NOTIFIED_LOW=0
NOTIFIED_FULL=0

while true; do
    CAPACITY=$(cat "$BAT/capacity")
    STATUS=$(cat "$BAT/status")

    if [ "$STATUS" = "Discharging" ]; then
        NOTIFIED_FULL=0
        if [ "$CAPACITY" -le 10 ] && [ "$NOTIFIED_LOW" -eq 0 ]; then
            notify-send -u critical "Battery Low" "Battery is at ${CAPACITY}%. Plug in your charger."
            NOTIFIED_LOW=1
        fi
    elif [ "$STATUS" = "Charging" ] || [ "$STATUS" = "Full" ]; then
        NOTIFIED_LOW=0
        if [ "$CAPACITY" -ge 100 ] && [ "$NOTIFIED_FULL" -eq 0 ]; then
            notify-send -u normal "Battery Full" "Battery is 100% charged. You can unplug."
            NOTIFIED_FULL=1
        fi
    fi

    sleep 60
done
