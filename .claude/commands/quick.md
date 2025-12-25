---
description: Make a small change quickly. Usage: /quick "what to change"
---

# /quick - Quick Change Mode

**Change:** $ARGUMENTS

---

## Is This Actually Quick?

### ✅ Quick (use this command)
- Less than 50 lines changed
- 1-2 files maximum
- No new features, just modifications
- Existing patterns, no design needed
- Not security-sensitive

### ❌ Not Quick (use /build instead)
- New feature or capability
- Multiple new files
- Requires design decisions
- Should have tests
- Security-sensitive

**If not quick:** Suggest `/build "$ARGUMENTS"` instead.

---

## Quick Workflow

1. **Locate** - Find the exact files to change
2. **Change** - Make the minimal change, follow existing patterns
3. **Test** - Run existing tests: `npm test`
4. **Commit** - `git commit -m "fix: $ARGUMENTS"` or `"chore: $ARGUMENTS"`

---

## Done

Report what changed. No ceremony needed for quick changes.
