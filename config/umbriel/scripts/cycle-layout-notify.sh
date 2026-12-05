#!/bin/sh
set -eu

umbriel msg workspace-set-layout toggle

layout=$(umbriel workspaces | sed -n 's/.*\[\(scrolling\|dwindle\|master\|stacking\)\].*(focused).*/\1/p')
if [ -n "$layout" ]; then
    notify-send --app-name=Umbriel \
        --hint=string:x-canonical-private-synchronous:layout \
        "Window layout" "$layout"
fi
