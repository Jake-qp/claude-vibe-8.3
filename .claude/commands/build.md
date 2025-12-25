---
description: Build a complete feature with frontend-first TDD. Usage: /build "feature description"
---

# /build - Build a Feature (Frontend-First Workflow)

**Feature:** $ARGUMENTS

---

## How This Works

Building happens in 5 phases. Each phase has ONE job and produces specific artifacts. You cannot skip phases.

**V8.3 Key Principle:** Agree on WHAT before building HOW. Visual/UX iteration happens BEFORE functional iteration.

---

## PRE-FLIGHT CHECK

### Is this actually a /build?

**Use /quick instead if:**
- Less than 50 lines of changes
- 1-2 files only
- No new features, just modifications
- Known patterns, no design needed

**Use /build if:**
- New feature or capability
- Multiple files needed
- Requires design decisions
- Should have test coverage

**Confirm:** This is a /build task. Proceeding with frontend-first phased workflow.

---

## PHASE 1: SPECIFICATION

**Goal:** Define WHO we're building for and WHAT we're building.

**Auto-load skills NOW:**
- `.claude/skills/spec/SKILL.md`
- `.claude/skills/ux/SKILL.md`

Read these skills before proceeding.

### Constraints
- ✅ Capture user context
- ✅ Present Feature Outline for approval
- ✅ Create .spec file with approved outline
- ❌ Do NOT write any code
- ❌ Do NOT design components
- ❌ Do NOT create files other than .spec

---

### STEP 1A: User Context Questions

Before writing anything, understand the user:

1. **Who is the primary user?** (Name them if possible)
2. **What is their context?** (Desktop at office? Mobile on-the-go?)
3. **What are their top 3 goals?** (What questions need answered at a glance?)
4. **What's their mental model?** (How do they think about this domain?)

**Wait for user to answer before continuing.**

---

### STEP 1B: Feature Outline (CRITICAL CHECKPOINT)

**After user context is captured, present the Feature Outline:**

```markdown
## 📋 Proposed Feature Outline

Based on [User]'s goals ([goal 1], [goal 2], [goal 3]), here's what I'm planning to build:

### Screens/Pages
1. **[Screen 1]** - [What it shows, why it matters]
2. **[Screen 2]** - [What it shows, why it matters]
3. **[Screen 3]** - [What it shows, why it matters]

### Key User Flows
1. **[Flow 1]:** [User] opens app → [step] → [outcome]
2. **[Flow 2]:** [User] wants to [goal] → [step] → [outcome]
3. **[Flow 3]:** [User] needs to [action] → [step] → [outcome]

### Out of Scope (for this build)
- [Feature not included]
- [Feature not included]

---

**Does this match what you're envisioning?**
- ✅ Looks good, proceed
- ➕ Add: [feature I forgot]
- ➖ Remove: [feature I don't need]
- 🔄 Change: [something is wrong]
```

**⚠️ DO NOT proceed until user explicitly approves the outline.**

- If user adds features → Update outline, re-confirm
- If user removes features → Move to Out of Scope, re-confirm
- If user approves → Continue to acceptance criteria

---

### STEP 1C: Finalize Specification

After outline is approved:

1. **Feature Discovery** - Ask about auth, persistence, mobile, offline, etc.
2. **CRUD Completeness** - Confirm operations for each entity
3. **Create .spec file** with all sections

### Deliverable

Create `[feature].spec` file:

```markdown
# Feature: [Name]

## User Context
- **Primary User:** [Who is this for? Name them.]
- **Context:** [When/where do they use this? Device?]
- **Top Goals:**
  1. [Most important goal]
  2. [Second priority]
  3. [Third priority]
- **Mental Model:** [How do they think about this domain?]
- **Key Questions:** [What do they need to know at a glance?]

## Feature Outline (Approved)

### Screens
1. **[Screen 1]** - [Purpose]
2. **[Screen 2]** - [Purpose]
3. **[Screen 3]** - [Purpose]

### Key User Flows
1. [Flow description]
2. [Flow description]
3. [Flow description]

### Out of Scope
- [Excluded feature 1]
- [Excluded feature 2]

## User Story
As a [user type]
I want to [action]
So that [benefit]

## Acceptance Criteria
- [ ] AC1: [Testable criterion]
- [ ] AC2: [Testable criterion]
- [ ] AC3: [Testable criterion]

## Edge Cases
- [Edge case 1]: Expected behavior
- [Edge case 2]: Expected behavior

## Success Definition
We'll know this works when: [observable outcome]
```

### Phase 1 Completion

**Show:** The complete .spec file with user context AND approved outline

**Log to SCRATCHPAD:**
```markdown
## Phase 1: Specification ✓
- File: [feature].spec
- User: [primary user name/type]
- Context: [device/situation]
- Top goals: [list]
- Screens approved: [count]
- Flows approved: [count]
- Out of scope: [list]
- Acceptance criteria: [count]
- Timestamp: [now]
```

**Ask:** "Specification complete with approved feature outline. Ready to design the visual experience?"

---

## PHASE 2: VISUAL DESIGN + UX

**Goal:** Create a visual UI the user can validate. Include realistic mock data.

**⚓ Context Anchor:** Re-read `[feature].spec` to refresh on user context, goals, AND approved outline before starting.

**Auto-load skills NOW:**
- `.claude/skills/ux/SKILL.md`
- `.claude/skills/ui-design/SKILL.md`
- `.claude/skills/frontend-design/SKILL.md`
- `.claude/skills/accessibility/SKILL.md`

**Read these skills NOW before writing any code.**

### Constraints
- ✅ Create working UI with mock data
- ✅ Build ONLY the approved screens from the outline
- ✅ Implement ONLY the approved flows from the outline
- ✅ Professional design quality (NOT optional)
- ✅ 3-4 realistic sample items showing different states
- ❌ NO backend / data persistence
- ❌ NO tests yet
- ❌ NO architecture decisions
- ❌ NO screens/features not in the approved outline

### Mock Data Requirements

Include realistic seed data, not placeholder text:

**Minimum:**
- 3-4 sample items showing different states
- At least one item in each status (active, completed, overdue, etc.)
- Realistic names and values (not "Test Project 1")
- Edge cases visible (long names, large numbers, empty states)

**Example for a Project Management App:**
```typescript
const MOCK_PROJECTS = [
  {
    name: "Johnson Kitchen Remodel",
    client: "Mike Johnson", 
    status: "active",
    budget: 45000,
    spent: 38500,  // Shows budget tracking
    tasksOverdue: 2  // Shows "on fire" state
  },
  {
    name: "Smith Bathroom Renovation", 
    client: "Sarah Smith",
    status: "active", 
    budget: 12000,
    spent: 4200,  // On track
    tasksOverdue: 0
  },
  {
    name: "Davis Deck Build",
    client: "Tom Davis",
    status: "completed",  // Shows completed state
    budget: 8000,
    spent: 7850
  }
];
```

### Design Quality Checklist

Your UI must pass these checks:
- [ ] Looks like a real SaaS product someone would pay for
- [ ] Clear visual hierarchy (most important = most prominent)
- [ ] Consistent spacing (4, 8, 12, 16, 24, 32 scale)
- [ ] No generic AI aesthetics (no purple gradients, no rainbow colors)
- [ ] All states covered: default, hover, loading, error, empty
- [ ] Information architecture matches user's mental model
- [ ] Primary actions are obvious and accessible
- [ ] Mobile-friendly if user is mobile (from spec)

### First /build in this project?

If no ARCHITECTURE.md exists:
1. Spawn initializer agent: `.claude/agents/initializer.md`
2. Create minimal ARCHITECTURE.md with stack decisions
3. Create SCRATCHPAD.md for session tracking

### Deliverable

Working visual UI that user can interact with and evaluate.

Mock data should be hardcoded but realistic. Show different states.

### Phase 2 Completion

**Show:** The visual UI with mock data

**Verify alignment with approved outline:**
- "I built [X] screens as we agreed: [list them]"
- "The key flows work: [list them]"
- "Features marked out of scope are NOT included: [list them]"

**Log to SCRATCHPAD:**
```markdown
## Phase 2: Visual Design + UX ✓
- Components: [list created components]
- Screens built: [list, should match approved outline]
- Flows implemented: [list, should match approved outline]
- Mock data: [count] sample items
- States shown: [list: active, completed, error, etc.]
- Design quality: Professional
- Timestamp: [now]
```

**Checkpoint:** "Here's how it looks and flows. Does this look right AND work right for your use case?"

**Wait for user approval before proceeding.**

---

## PHASE 3: TECHNICAL DESIGN

**Goal:** Design the data layer to support the validated UI.

**⚓ Context Anchor:** Re-read `[feature].spec` to refresh on user context, approved outline, and goals before starting.

**Auto-load skills NOW:**
- `.claude/skills/database/SKILL.md`
- `.claude/skills/backend/SKILL.md`
- `.claude/skills/design/SKILL.md`

### Constraints
- ✅ Create ARCHITECTURE.md (if not exists)
- ✅ Create docs/DATA-MODELS.md
- ✅ Define types/interfaces based on validated UI
- ✅ Plan API contracts if applicable
- ❌ NO implementation code yet
- ❌ NO tests yet

### Scale Considerations

Before finalizing data models, consider:
- **Volume:** How many records expected? (10? 1,000? 1,000,000?)
- **Pagination:** Which lists need pagination?
- **Indexes:** Which queries need database indexes?
- **Virtualization:** Any long lists need UI virtualization?

Document assumptions in ARCHITECTURE.md. Don't over-engineer, but don't ignore scale entirely.

### Data Models From UI

Your data models should support everything shown in the validated UI:
- All fields visible in the UI
- All states shown (active, completed, overdue)
- All relationships implied by the design
- All aggregations needed (counts, totals)

### Deliverables

**Create/update:** `docs/DATA-MODELS.md`

```markdown
# Data Models

## [Entity Name]

| Field | Type | Description |
|-------|------|-------------|
| id | string | Unique identifier |
| name | string | Display name |
| status | enum | active, completed, archived |
| ... | ... | ... |

## Relationships
- [Entity A] has many [Entity B]
- ...

## Indexes
- [field] for [query pattern]
```

**Create/update:** `ARCHITECTURE.md` with technical decisions

### Phase 3 Completion

**Show:** Data models and technical decisions

**Log to SCRATCHPAD:**
```markdown
## Phase 3: Technical Design ✓
- Data models: [list entities]
- Relationships: [count]
- API endpoints: [count if applicable]
- Timestamp: [now]
```

**Checkpoint:** "Technical design complete. Data models support all UI elements. Ready to build?"

---

## PHASE 4: BUILD

**Goal:** Write tests, implement data layer, connect UI to real data.

**⚓ Context Anchor:** Re-read `[feature].spec` to refresh on user context and goals before starting.

**Auto-load skills NOW:**
- `.claude/skills/tdd/SKILL.md`
- `.claude/skills/testing/SKILL.md`
- `.claude/skills/error-handling/SKILL.md`

### Regression Protection (CRITICAL)

**If tests already exist in this project:**

1. **Baseline:** Run ALL existing tests FIRST
   ```bash
   npm test 2>&1
   ```
2. **Record:** Note how many tests pass (e.g., "42 tests passing")
3. **Build:** Make your changes (write new tests, implement features)
4. **Verify:** Run ALL tests again
5. **Compare:** Original tests MUST still pass + new tests pass

**If any previously-passing test now fails → STOP.**
- Do not commit
- Fix the regression first
- Never break existing functionality to add new functionality

### What to Test

| Area | Test? | Why |
|------|-------|-----|
| Data models / types | ✅ Yes | Catch type errors |
| Storage CRUD operations | ✅ Yes | Core functionality |
| Business logic (calculations) | ✅ Yes | Correct math matters |
| API endpoints | ✅ Yes | Contract validation |
| User flows (E2E) | ✅ Key flows | Catch integration issues |
| Visual appearance | ❌ No | Can't test "looks good" |
| Layout/spacing | ❌ No | Human judgment |

### Build Order

1. **Write tests first** for data layer operations
2. **Implement storage/backend** to make tests pass
3. **Connect UI to real data** (replace mock data)
4. **Add error handling** for edge cases

### Constraints
- ✅ Write tests for data layer + business logic
- ✅ Implement to make tests pass
- ✅ Replace mock data with real data
- ✅ Handle errors gracefully
- ❌ Do NOT modify approved UI design without discussion
- ❌ If tests seem wrong, STOP and discuss first

### Phase 4 Completion

**Required proof - run and show output:**
```bash
npm test 2>&1
```

All tests MUST pass.

**Show:** Test output demonstrating all tests passing

**Log to SCRATCHPAD:**
```markdown
## Phase 4: Build ✓
- Test files: [list]
- Tests written: [count]
- Tests passing: [X]/[X]
- Implementation files: [list]
- Mock data replaced: Yes
- Timestamp: [now]
```

**Checkpoint:** "All [X] tests passing. UI connected to real data. Ready to verify?"

---

## PHASE 5: VERIFICATION

**Goal:** Full verification against specification.

**⚓ Context Anchor:** Re-read `[feature].spec` to refresh on user context, approved outline, and goals before starting.

**Auto-load skill NOW:** `.claude/skills/verification/SKILL.md`

### Verification Checklist

**1. Tests pass (fresh run)**
```bash
npm test 2>&1
```

**2. Build succeeds**
```bash
npm run build 2>&1
```

**3. Spec compliance**

Go through each acceptance criterion in the .spec file:
- [ ] AC1: Implemented? Tested?
- [ ] AC2: Implemented? Tested?
- [Continue for all]

**4. Outline compliance**

Verify against approved Feature Outline:
- [ ] All approved screens implemented?
- [ ] All approved flows working?
- [ ] No out-of-scope features added?

**5. Edge cases**

Check each edge case from the .spec:
- [ ] Edge case 1: Handled correctly?
- [ ] Edge case 2: Handled correctly?

**6. Error handling**
- [ ] Invalid inputs handled?
- [ ] User sees friendly error messages?
- [ ] No stack traces exposed?

**7. User context verification**
- [ ] Primary user's top goals are easily achievable?
- [ ] Information architecture matches mental model?
- [ ] Works in user's context (mobile/desktop)?

### Phase 5 Completion

**Log to SCRATCHPAD:**
```markdown
## Phase 5: Verification ✓
- Tests: [X] passing
- Build: Success
- Spec criteria: [X]/[X] verified
- Outline screens: [X]/[X] built
- Outline flows: [X]/[X] working
- Edge cases: [X]/[X] handled
- User goals: Verified
- Timestamp: [now]

## Evidence Log
[Paste test output]
[Paste build output]
```

### Commit

```bash
git add -A
git commit -m "feat: [feature name]

- [summary of what was built]
- [X] tests added
- Closes #[issue] (if applicable)"
```

---

## DONE

**Report:**
- What was built
- User context: [who, device, primary goal]
- Feature Outline: [screens, flows, out of scope]
- Files created
- Tests added ([count])
- Spec compliance: [X]/[X] criteria
- Any follow-up items → add to .tasks

**The feature is complete when:**
1. Feature Outline was approved (Phase 1)
2. User validated the visual design (Phase 2)
3. All tests pass
4. Build succeeds
5. All spec criteria verified
6. Evidence logged to SCRATCHPAD
