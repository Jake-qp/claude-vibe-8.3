#!/bin/bash
# Claude Code V8.1 - Notification Hook

TITLE="$1"
MESSAGE="$2"

if command -v osascript &> /dev/null; then
    osascript -e "display notification \"$MESSAGE\" with title \"Claude Code: $TITLE\"" 2>/dev/null
fi

if command -v notify-send &> /dev/null; then
    notify-send "Claude Code: $TITLE" "$MESSAGE" 2>/dev/null
fi

exit 0
