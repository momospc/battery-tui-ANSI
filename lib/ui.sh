#!/usr/bin/env bash

battery_icon() {
    local p="$1" s="$2"

    if [[ "$s" =~ Charging ]]; then
        echo "󰂄"
    elif ((p >= 90)); then echo "󰁹"
    elif ((p >= 70)); then echo "󰂀"
    elif ((p >= 50)); then echo "󰁿"
    elif ((p >= 30)); then echo "󰁽"
    elif ((p >= 10)); then echo "󰁺"
    else echo "󰂃"
    fi
}

battery_color() {
    local p="$1"
    ((p <= 10)) && echo "31" && return
    ((p <= 30)) && echo "33" && return
    echo "32"
}

draw_ui() {
    local STATUS="$1"
    local PERCENT="$2"
    local TIME="$3"

    local ICON COLOR BAR_FILLED BAR_EMPTY BAR

    ICON=$(battery_icon "$PERCENT" "$STATUS")
    COLOR=$(battery_color "$PERCENT")

    BAR_FILLED=$((PERCENT / 5))
    BAR_EMPTY=$((20 - BAR_FILLED))

    BAR="$(printf "%0.s█" $(seq 1 $BAR_FILLED))$(printf "%0.s░" $(seq 1 $BAR_EMPTY))"

    printf "\033[H"
    printf "\n  %s  Battery Monitor\n\n" "$ICON"
    printf "  Status : %s\n" "$STATUS"
    printf "  Charge : \033[%sm%s%%\033[0m\n" "$COLOR" "$PERCENT"
    printf "  Time   : %s\n\n" "$TIME"
    printf "  [ %s ]\n\n" "$BAR"
    printf "  ESC / q to quit\n"
}

draw_error() {
    clear
    printf "\n  ❌ %s\n" "$1"
}

