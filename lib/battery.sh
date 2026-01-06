#!/usr/bin/env bash

get_battery_info() {
    if command -v upower &>/dev/null; then
        BAT=$(upower -e | grep battery | head -n1) || return 1

        STATUS=$(upower -i "$BAT" | awk -F': ' '/state:/ {print $2}')
        PERCENT=$(upower -i "$BAT" | awk -F': ' '/percentage:/ {print $2}' | tr -d '%')
        TIME=$(upower -i "$BAT" | awk -F': ' '/time to/ {print $2}')

        echo "$STATUS|$PERCENT|${TIME:-Unknown}"
        return
    fi

    BAT="/sys/class/power_supply/BAT0"
    [[ ! -d "$BAT" ]] && return 1

    STATUS=$(<"$BAT/status")
    PERCENT=$(<"$BAT/capacity")

    echo "$STATUS|$PERCENT|Unknown"
}

