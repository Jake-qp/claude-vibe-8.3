---
description: Get help with Claude Code. Usage: /help [topic]
---

# /help - Guidance

**Topic:** $ARGUMENTS

---

## Commands

| Command | When to Use |
|---------|-------------|
| /quick | Small changes, < 50 lines |
| /build | New features (phased frontend-first workflow) |
| /fix | Bug fixes |
| /refactor | Code improvement, no behavior change |
| /harden | Add tests to existing code |
| /batch | Process multiple tasks |
| /brainstorm | Explore vague ideas |
| /launch | Production readiness check |
| /status | See current state |

---

## The V8.3 /build Workflow

```
Phase 1: Spec
├─ Capture user context (who, device, goals)
├─ Present Feature Outline for approval ← KEY CHECKPOINT
└─ Create .spec file

Phase 2: Visual Design
├─ Build ONLY approved screens
├─ Realistic mock data
└─ User validates look/feel

Phase 3: Technical Design
└─ Data models from validated UI

Phase 4: Build
├─ Write tests
├─ Implement to pass tests
└─ Connect UI to real data

Phase 5: Verification
└─ All tests pass, all criteria verified
```

Each phase has ONE job. Can't skip ahead.

---

## Feature Outline (V8.3)

In Phase 1, Claude presents:
- Proposed screens/pages
- Key user flows
- Out of scope items

**You must approve before Phase 2 begins.**

This catches misalignment BEFORE any code is written.

---

## Common Questions

**"It built the wrong features"**
- In V8.3, you should see the Feature Outline first
- Say "Let's revisit the Feature Outline"

**"Tests are failing"**
- In Phase 4? Keep implementing
- After Phase 5? Debug with /fix

**"Can I skip tests?"**
- Use /quick for tiny changes
- Use /harden later to add tests
- /build requires TDD

**"Stuck on same error"**
- 3-failure rule: stop, try different approach
- Spawn fixer agent: `.claude/agents/fixer.md`
