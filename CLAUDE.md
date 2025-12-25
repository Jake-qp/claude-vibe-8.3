# Project: [Name]

> [One sentence: what this does and for whom]

## Stack

- **Framework:** [Next.js / React / etc.]
- **Language:** [TypeScript / JavaScript]
- **Database:** [PostgreSQL / SQLite / etc.]
- **Styling:** [Tailwind / CSS Modules / etc.]

## Commands

```bash
npm run dev      # Start dev server
npm test         # Run tests
npm run build    # Production build
npm run lint     # Linting
```

## Structure

```
src/
  app/           # App directory
  components/    # UI components
  lib/           # Utilities
  __tests__/     # Test files
```

## Conventions

- [Your code style rules]
- [Your naming conventions]
- [Any gotchas]

---

## Claude Code V8.3

### What's New in V8.3

- **Feature Outline checkpoint**: Phase 1 now presents screens + flows for approval BEFORE any UI work
- **Explicit scope agreement**: User sees and approves what will/won't be built
- **Catches misalignment early**: No more "I built the wrong thing beautifully"
- **Iterative build support**: Subsequent builds reference existing spec, propose additions

### Quick Reference

| Need | Command | Description |
|------|---------|-------------|
| Tiny change | `/quick "change"` | < 50 lines, 1-2 files, no new features |
| New feature | `/build "feature"` | Full phased workflow with frontend-first TDD |
| Fix bug | `/fix "bug"` | Debugging flow |
| Improve code | `/refactor "goal"` | Safe improvements |
| Add tests to existing code | `/harden` | Retrofit tests and hardening |
| Batch tasks | `/batch` | Process queue |
| Explore idea | `/brainstorm "idea"` | Clarify vague ideas |
| Launch check | `/launch` | Production readiness |
| See status | `/status` | Current state |
| Get help | `/help` | Guidance |

### The V8.3 Workflow (Frontend-First)

```
┌─────────────────────────────────────────────────────────────────┐
│                    /build "feature"                              │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  PHASE 1: SPECIFICATION                                          │
│  ├─ Auto-load: spec, ux skills                                  │
│  ├─ STEP 1A: Capture user context (who, device, goals)          │
│  ├─ STEP 1B: Present Feature Outline for approval ← NEW         │
│  │   ├─ Screens/Pages planned                                   │
│  │   ├─ Key User Flows                                          │
│  │   ├─ Out of Scope items                                      │
│  │   └─ WAIT for user approval                                  │
│  ├─ STEP 1C: Finalize .spec with approved outline               │
│  └─ Checkpoint: "Spec complete with outline. Ready to design?"  │
│                           ↓                                      │
│  PHASE 2: VISUAL DESIGN + UX                                     │
│  ├─ Auto-load: ux, ui-design, frontend-design, accessibility    │
│  ├─ Build ONLY approved screens from outline                    │
│  ├─ Implement ONLY approved flows from outline                  │
│  ├─ Professional design with realistic mock data                │
│  ├─ Output: Visual UI user can interact with                    │
│  └─ Checkpoint: "Does this look right AND work right?"          │
│                           ↓                                      │
│  PHASE 3: TECHNICAL DESIGN                                       │
│  ├─ Auto-load: database, backend, design skills                 │
│  ├─ Data models derived FROM validated UI                       │
│  ├─ Output: ARCHITECTURE.md, DATA-MODELS.md                     │
│  └─ Checkpoint: "Technical design ready. Proceed to build?"     │
│                           ↓                                      │
│  PHASE 4: BUILD                                                  │
│  ├─ Auto-load: tdd, testing, error-handling skills              │
│  ├─ Write tests for data layer + business logic                 │
│  ├─ Implement storage/backend                                   │
│  ├─ Connect UI to real data (replace mocks)                     │
│  ├─ Output: Working app with tests passing                      │
│  └─ Checkpoint: "All tests passing. Ready to verify?"           │
│                           ↓                                      │
│  PHASE 5: VERIFICATION                                           │
│  ├─ Auto-load: verification skill                               │
│  ├─ All tests pass, build succeeds                              │
│  ├─ All spec criteria AND outline compliance verified           │
│  └─ Output: Evidence log in SCRATCHPAD                          │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

### The Feature Outline Checkpoint (V8.3)

**Why it matters:**

| Without Feature Outline | With Feature Outline |
|------------------------|---------------------|
| Claude infers screens from goals | User sees exactly what will be built |
| Misalignment discovered in Phase 2 | Misalignment discovered in Phase 1 |
| Scope is implicit | Scope is explicit (Out of Scope documented) |
| User surprised by missing features | User explicitly approved/declined features |

**Example Feature Outline:**

```markdown
## 📋 Proposed Feature Outline

Based on Pete's goals (see what's on fire, today's tasks, quick add), 
here's what I'm planning to build:

### Screens/Pages
1. **Dashboard** - Urgent items, today's tasks at a glance
2. **Projects List** - All projects with status indicators
3. **Project Detail** - Tasks, materials, budget for one project
4. **Quick Add Modal** - Fast entry without leaving current screen

### Key User Flows
1. Pete opens app → sees what's on fire immediately
2. Pete taps a project → sees tasks and budget status
3. Pete taps + button → adds a task or note quickly

### Out of Scope (for this build)
- Crew scheduling
- Invoicing
- Multi-user access

---

Does this match what you're envisioning?
```

### Why Frontend-First?

| Type of Iteration | Speed | Cost to Change | When |
|-------------------|-------|----------------|------|
| **Feature Outline** | Fastest | Lowest | Phase 1 - "is this what you want?" |
| **Visual/UX iteration** | Fast | Low | Phase 2 - "does it look and feel right?" |
| **Functional iteration** | Slow | High | Phase 4 - "does it work correctly?" |

**Key insight:** Catch misalignment at the cheapest possible moment.

### Phase Rules

**PHASE 1 - SPECIFICATION**
- Capture user context (who, device, goals, mental model)
- **Present Feature Outline and WAIT for approval**
- Create the .spec file with approved outline
- Do NOT write any code
- Do NOT create UI components
- ONLY define what we're building and for whom

**PHASE 2 - VISUAL DESIGN + UX**
- Build ONLY approved screens from the outline
- Implement ONLY approved flows from the outline
- Create working visual UI with mock data
- 3-4 realistic sample items (not "Test Project 1")
- Professional design quality is the DEFAULT
- Do NOT write backend code
- Do NOT write tests

**PHASE 3 - TECHNICAL DESIGN**
- Data models derived from validated UI
- Create ARCHITECTURE.md, DATA-MODELS.md
- Do NOT write implementation code
- ONLY design the technical solution

**PHASE 4 - BUILD**
- Run baseline tests first (regression protection)
- Write tests for data layer and business logic
- Implement storage/backend
- Connect UI to real data (replace mocks)
- Do NOT modify approved UI without discussion
- Tests MUST pass

**PHASE 5 - VERIFICATION**
- Verify everything works
- Run all tests, show output
- Check each spec criterion
- Check outline compliance (all screens/flows built)
- Log evidence to SCRATCHPAD

### Skills (24)

Skills provide domain expertise. They auto-load based on phase and context.

#### Process Skills (12)
| Skill | When | Artifacts |
|-------|------|-----------|
| brainstorm | Vague ideas | - |
| spec | Phase 1 | .spec file with outline |
| ux | Phase 1 + Phase 2 | User context in spec |
| design | Phase 3 | API contracts |
| verify-api | External dependencies | SCRATCHPAD notes |
| implementation-plan | Breaking into tasks | SCRATCHPAD plan |
| tdd | Phase 4 | Test files |
| debugging | Bug investigation | - |
| security | Auth, payments, PII | docs/SECURITY.md |
| verification | Phase 5 | Evidence log |
| error-handling | Phase 4 | Error patterns |

#### Domain Skills (13)
| Skill | When | Artifacts |
|-------|------|-----------|
| ui-design | Phase 2 | DESIGN-SYSTEM.md |
| frontend-design | Phase 2 | Professional aesthetics |
| frontend | Phase 4 (connect real data) | - |
| backend | Phase 4 (API) | docs/API-CONTRACTS.md |
| database | Phase 3 (data) | docs/DATA-MODELS.md |
| testing | Phase 4 setup | - |
| performance | Optimization | - |
| accessibility | UI work | - |
| devops | CI/CD, deploy | docs/DEPLOYMENT.md |
| integration | Third-party | - |
| mobile | React Native | - |
| documentation | README, guides | README.md |
| compliance | GDPR, PCI | docs/COMPLIANCE.md |

### Skills Auto-Routing

Skills load automatically based on context. The vibe coder should NEVER think about skills.

| Context | Skills Auto-Loaded |
|---------|-------------------|
| Phase 1 (any) | spec, ux |
| Phase 2 (any) | ux, ui-design, frontend-design, accessibility |
| Phase 3 (any) | database, backend, design |
| Phase 4 (any) | tdd, testing, error-handling |
| Phase 5 (any) | verification |
| Prompt mentions "auth" or "login" | security |
| Prompt mentions "payment" | security, compliance |
| Prompt mentions "mobile" or "React Native" | mobile |
| `/fix` command | debugging |
| External API mentioned | verify-api, integration |

### Agents (5)

| Agent | Purpose | When |
|-------|---------|------|
| initializer | Project setup | First /build, no ARCHITECTURE.md |
| explorer | Read-only investigation | Large codebase exploration |
| reviewer | Quality review | Before /launch |
| researcher | API verification | External dependencies |
| fixer | Error recovery | 3+ failures on same issue |
