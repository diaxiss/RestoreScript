#!/usr/bin/env bash

action=$(notify-send \
    --app-name="Power" \
    --urgency=critical \
    --expire-time=10000 \
    --action="shutdown=Shutdown" \
    --action="cancel=Cancel" \
    "Shutdown computer?" \
    "Are you sure you want to shut down?")

if [ "$action" = "shutdown" ]; then
    systemctl poweroff
fi
