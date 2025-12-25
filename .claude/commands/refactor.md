---
description: Safely improve code without changing behavior. Usage: /refactor "goal"
---

# /refactor - Safe Code Improvement

**Goal:** $ARGUMENTS

---

## Rules

1. **No behavior changes** - tests must pass without modification
2. **Small steps** - one refactoring at a time
3. **Commit often** - each step independently revertable
4. **Tests required** - ensure coverage exists before refactoring

---

## Phase 1: Safety Check

Do tests exist for the code being refactored?
- Yes → proceed
- No → write tests first OR use `/harden` first

Create checkpoint:
```bash
git stash  # or commit current work
```

---

## Phase 2: Execute

For each refactoring step:
1. Make ONE change
2. Run tests immediately
3. If pass: commit
4. If fail: revert, rethink

```bash
npm test && git commit -m "refactor: [what changed]"
```

---

## Phase 3: Verify

- All tests pass
- Behavior unchanged
- Code measurably better

---

## If Something Breaks

```bash
git stash pop  # or reset to checkpoint
```

Refactoring should NEVER break things.
