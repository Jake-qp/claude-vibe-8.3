---
description: Show current project state. Usage: /status
---

# /status - Current State

---

## Quick Status

```bash
# Project
head -1 CLAUDE.md

# Branch
git branch --show-current

# Current phase
cat .claude/state/current-phase 2>/dev/null || echo "No active phase"

# Uncommitted changes
git status --porcelain | wc -l
```

---

## Test Health

```bash
npm test 2>&1 | tail -5
```

---

## Recent Activity

```bash
git log --oneline -5
```

---

## Pending Tasks

```bash
grep "^\[ \]" .tasks 2>/dev/null | head -5
```
