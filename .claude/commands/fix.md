---
description: Fix a bug with proper debugging. Usage: /fix "bug description"
---

# /fix - Fix a Bug

**Bug:** $ARGUMENTS

---

## Phase 1: Reproduce

1. Get exact reproduction steps
2. Create a failing test that demonstrates the bug
3. Verify test fails for the right reason

```
Reproduction:
1. [step]
2. [step]
Expected: [what should happen]
Actual: [what happens]
```

---

## Phase 2: Investigate

**Load skill:** `.claude/skills/debugging/SKILL.md`

Find the root cause:
- Don't guess - trace the actual code path
- Use logging/debugger to follow data
- Check recent commits for regressions

**Document:**
```
Root Cause: [What is actually broken and why]
```

---

## Phase 3: Three-Failure Rule

If stuck after 3 attempts:
1. STOP trying the same approach
2. Spawn: `.claude/agents/explorer.md` or `.claude/agents/fixer.md`
3. Reassess: Is root cause analysis correct?

---

## Phase 4: Fix

- Fix root cause, not symptoms
- Minimal change
- Can modify tests in /fix mode (unlike /build)

---

## Phase 5: Verify

**Run and show:**
```bash
npm test 2>&1
```

1. Bug reproduction test now passes
2. All other tests still pass

---

## Phase 6: Commit

```bash
git commit -m "fix: $description

Root cause: [what was wrong]
Fix: [what we changed]"
```
