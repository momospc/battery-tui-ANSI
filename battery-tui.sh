#!/usr/bin/env bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$BASE_DIR/lib/battery.sh"
source "$BASE_DIR/lib/ui.sh"
source "$BASE_DIR/lib/utils.sh"

cleanup() {
    tput cnorm
    clear
    exit 0
}

trap cleanup INT TERM EXIT

tput civis
clear

while true; do
    BATTERY_DATA=$(get_battery_info) || {
        draw_error "No battery detected"
        sleep 2
        cleanup
    }

    IFS='|' read -r STATUS PERCENT TIME <<<"$BATTERY_DATA"

    draw_ui "$STATUS" "$PERCENT" "$TIME"

    # non-blocking key read (ESC or q)
    read -rsn1 -t 1 KEY || true
    if [[ "$KEY" == $'\e' || "$KEY" == "q" ]]; then
        cleanup
    fi
done

