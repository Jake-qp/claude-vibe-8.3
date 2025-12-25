#!/bin/bash
# Claude Code V8.1 - Checkpoint Hook

mkdir -p .claude/state

if [ -f "SCRATCHPAD.md" ]; then
    TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
    echo "" >> SCRATCHPAD.md
    echo "---" >> SCRATCHPAD.md
    echo "**Checkpoint:** $TIMESTAMP" >> SCRATCHPAD.md
    
    if git rev-parse --git-dir > /dev/null 2>&1; then
        BRANCH=$(git branch --show-current 2>/dev/null)
        COMMIT=$(git rev-parse --short HEAD 2>/dev/null || echo "none")
        echo "- Branch: $BRANCH" >> SCRATCHPAD.md
        echo "- Last commit: $COMMIT" >> SCRATCHPAD.md
    fi
fi

if git rev-parse --git-dir > /dev/null 2>&1; then
    if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
        git add -A
        TIMESTAMP=$(date +"%Y%m%d-%H%M%S")
        git commit -m "checkpoint: $TIMESTAMP" --no-verify 2>/dev/null
    fi
fi

exit 0
