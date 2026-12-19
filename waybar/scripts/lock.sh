#!/usr/bin/env bash

action=$(notify-send \
    --app-name="Lock" \
    --urgency=critical \
    --expire-time=10000 \
    --action="lock=Lock" \
    --action="cancel=Cancel" \
    "Lock your computer?" \
    "Are you sure you want to terminate the current session?")

if [ "$action" = "lock" ]; then
    hyprlock
fi
