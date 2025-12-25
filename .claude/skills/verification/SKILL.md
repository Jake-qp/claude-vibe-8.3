---
name: verification
description: Verify work before completion
phase: 5
artifact: "Evidence log in SCRATCHPAD"
---

# Verification Skill

Prove the work is complete with evidence.

## Required Checks

### 1. Tests Pass

```bash
npm test 2>&1
```

Show the output. All tests must pass.

### 2. Build Succeeds

```bash
npm run build 2>&1
```

Show the output. Build must succeed.

### 3. Spec Compliance

Open the .spec file. For EACH acceptance criterion:
- Is it implemented?
- Is it tested?

### 4. Edge Cases

For each edge case in the .spec:
- Is it handled?
- What happens when triggered?

## Evidence Log

Add to SCRATCHPAD.md:

```markdown
## Verification Evidence - [Feature]

### Automated Checks
- Tests: ✅ [X] passing, 0 failing
- Build: ✅ Success

### Spec Compliance
- [x] AC1: [criterion] - implemented, tested
- [x] AC2: [criterion] - implemented, tested

### Edge Cases
- [x] [edge case] - handled: [how]

### Timestamp
[date and time]
```

## Exit

- All tests pass (proven)
- Build succeeds (proven)
- All spec criteria verified
- Evidence logged
- Ready to commit and report
