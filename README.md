# Claude Code V8.3

> A vibe coding system for building production-quality apps with Claude Code

## What is This?

Claude Code V8.3 is a structured workflow system that turns natural language descriptions into production-ready applications. It's designed for **vibe coders** - developers who describe what they want in plain English rather than writing detailed technical specifications.

**Example:** You say *"Build me a project management app for my construction company"* and Claude Code guides you through a proven 5-phase process to create a polished, tested, production-ready application.

## What's New in V8.3

**The Feature Outline Checkpoint** - Phase 1 now includes an explicit step where Claude presents the proposed screens and flows for your approval BEFORE any UI work begins.

| Problem in V8.2 | Solution in V8.3 |
|-----------------|------------------|
| Claude inferred features from goals | Claude presents Feature Outline for approval |
| Misalignment discovered in Phase 2 (after UI work) | Misalignment caught in Phase 1 (before any code) |
| Scope was implicit | Scope is explicit with "Out of Scope" section |
| You might be surprised by missing features | You explicitly approve/decline features |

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
- ✅ Looks good, proceed
- ➕ Add: [feature I forgot]
- ➖ Remove: [feature I don't need]
```

## Key Philosophy

### Agree on WHAT Before Building HOW

V8.3 adds a critical alignment step:

| Step | When | Cost to Fix |
|------|------|-------------|
| **Feature Outline** | Phase 1 | Minutes (just conversation) |
| Visual Design | Phase 2 | Low (no backend yet) |
| Technical Design | Phase 3 | Medium |
| Build | Phase 4 | High (tests + backend) |

Catching "I actually need crew scheduling, not task management" in Phase 1 is free. Catching it in Phase 4 costs hours.

### Frontend-First Development

V8.3 continues the frontend-first approach from V8.2:

| Traditional | V8.3 Frontend-First |
|-------------|---------------------|
| 1. Design database | 1. Understand the USER |
| 2. Build backend | 2. **Agree on Feature Outline** ← NEW |
| 3. Write tests | 3. Create visual UI with mock data |
| 4. Create UI | 4. Design data models from validated UI |
| 5. Hope it looks right | 5. Write tests + implement |

### Skills Over Agents

Instead of complex multi-agent orchestration, V8.3 uses **skills** - focused expertise documents that load automatically based on what you're building. This keeps token usage low while maintaining high-quality output.

## Installation

```bash
# Copy to your project root
cp -r claude-code-v8.3/* /path/to/your/project/

# Make hooks executable
chmod +x /path/to/your/project/.claude/hooks/*.sh

# Edit CLAUDE.md with your project details (stack, conventions, etc.)
```

## Quick Start

```bash
# Start Claude Code in your terminal
claude

# Build a new feature
/build "user dashboard with activity feed"

# Quick change (< 50 lines)
/quick "change the button color to blue"

# Fix a bug
/fix "login form not submitting"
```

## The 5-Phase Workflow

When you run `/build "feature"`, Claude Code follows this workflow:

```
┌─────────────────────────────────────────────────────────────┐
│  PHASE 1: SPECIFICATION                                      │
│  ├─ Step 1A: Asks about the user (who, device, goals)       │
│  ├─ Step 1B: Presents Feature Outline for approval ← NEW    │
│  │   ├─ Proposed screens                                     │
│  │   ├─ Key user flows                                       │
│  │   ├─ Out of scope items                                   │
│  │   └─ WAITS for your approval                              │
│  ├─ Step 1C: Finalizes .spec file                            │
│  └─ Checkpoint: "Spec complete. Ready to design?"            │
├─────────────────────────────────────────────────────────────┤
│  PHASE 2: VISUAL DESIGN + UX                                 │
│  ├─ Builds: ONLY approved screens from outline               │
│  ├─ Implements: ONLY approved flows from outline             │
│  ├─ Shows: Realistic mock data (3-4 sample items)            │
│  ├─ Quality: Must look like real SaaS, not a prototype       │
│  └─ Checkpoint: "Does this look right AND work right?"       │
├─────────────────────────────────────────────────────────────┤
│  PHASE 3: TECHNICAL DESIGN                                   │
│  ├─ Creates: Data models derived FROM the validated UI       │
│  ├─ Documents: ARCHITECTURE.md, DATA-MODELS.md               │
│  └─ Checkpoint: "Technical design ready. Proceed to build?"  │
├─────────────────────────────────────────────────────────────┤
│  PHASE 4: BUILD                                              │
│  ├─ Writes: Tests for data layer and business logic          │
│  ├─ Implements: Backend/storage to make tests pass           │
│  ├─ Connects: UI to real data (replaces mocks)               │
│  └─ Checkpoint: "All tests passing. Ready to verify?"        │
├─────────────────────────────────────────────────────────────┤
│  PHASE 5: VERIFICATION                                       │
│  ├─ Runs: All tests, build process                           │
│  ├─ Checks: Every spec criterion + outline compliance        │
│  └─ Logs: Evidence to SCRATCHPAD.md                          │
└─────────────────────────────────────────────────────────────┘
```

## Commands

| Command | When to Use | What It Does |
|---------|-------------|--------------|
| `/build "feature"` | New features | Full 5-phase workflow with Feature Outline |
| `/quick "change"` | Tiny changes (< 50 lines) | Fast, no ceremony |
| `/fix "bug"` | Something's broken | Debugging workflow |
| `/refactor "goal"` | Improve existing code | Safe improvements |
| `/harden` | Add tests to existing code | Retrofit tests |
| `/batch` | Multiple tasks overnight | Process task queue |
| `/brainstorm "idea"` | Vague ideas | Clarify before building |
| `/launch` | Before go-live | Production readiness check |
| `/status` | Where am I? | Current state summary |
| `/help` | Lost? | Guidance |

## Skills System

Skills are domain expertise that auto-load based on context. You never have to think about them.

### How Skills Auto-Load

| Context | Skills Loaded |
|---------|---------------|
| Phase 1 (Specification) | spec, ux |
| Phase 2 (Visual Design) | ux, ui-design, frontend-design, accessibility |
| Phase 3 (Technical Design) | database, backend, design |
| Phase 4 (Build) | tdd, testing, error-handling |
| Phase 5 (Verification) | verification |
| Auth/login mentioned | security |
| Payment mentioned | security, compliance |
| Mobile mentioned | mobile |
| External API mentioned | verify-api, integration |

### All 24 Skills

**Process Skills (12):**
brainstorm, spec, ux, design, verify-api, implementation-plan, tdd, debugging, security, verification, error-handling

**Domain Skills (13):**
ui-design, frontend-design, frontend, backend, database, testing, performance, accessibility, devops, integration, mobile, documentation, compliance

## Key Files

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Main project config - edit this for your project |
| `.claude/commands/*.md` | Command definitions |
| `.claude/skills/*/SKILL.md` | Domain expertise |
| `.claude/agents/*.md` | Specialized agents (initializer, fixer, etc.) |
| `.claude/hooks/*.sh` | Automation scripts |
| `SCRATCHPAD.md` | Session notes and evidence (created during builds) |
| `[feature].spec` | Feature specifications with approved outline |

## Example Session

```
You: /build "project management dashboard for construction company"

Claude: [PHASE 1 - SPECIFICATION]
        Loading skills: spec, ux
        
        Before I design this, I need to understand the user:
        
        1. Who is the primary user? (e.g., "Pete, the owner")
        2. What device will they use? (desktop in office? phone on job site?)
        3. What are their top 3 goals?
        4. What do they need to know at a glance?
        
You: Pete the owner, mostly on his phone between job sites. 
     He needs to know: what's on fire, what's due today, project status.

Claude: ## 📋 Proposed Feature Outline
        
        Based on Pete's goals, here's what I'm planning to build:
        
        ### Screens/Pages
        1. **Dashboard** - Urgent items, today's tasks at a glance
        2. **Projects List** - All projects with status indicators
        3. **Project Detail** - Tasks, budget, materials for one project
        4. **Quick Add Modal** - Fast task/note entry
        
        ### Key User Flows
        1. Pete opens app → sees what's on fire immediately
        2. Pete taps project → sees tasks and budget status
        3. Pete taps + → adds task or note quickly
        
        ### Out of Scope (for this build)
        - Crew scheduling
        - Invoicing
        - Client portal
        - Multi-user access
        
        Does this match what you're envisioning?

You: Yes, but I actually need crew scheduling too

Claude: Updated Feature Outline:
        
        ### Screens/Pages
        1. **Dashboard** - Urgent items, today's tasks
        2. **Projects List** - All projects with status
        3. **Project Detail** - Tasks, budget, materials
        4. **Crew Schedule** - Who's working where, when  ← ADDED
        5. **Quick Add Modal** - Fast entry
        
        ### Key User Flows
        [updated flows...]
        
        ### Out of Scope
        - Invoicing
        - Client portal
        - Multi-user access
        
        Does this look right now?

You: Perfect!

Claude: [Creates project-dashboard.spec with approved outline]
        
        Specification complete with approved Feature Outline. 
        Ready to design the visual experience?

You: Yes

Claude: [PHASE 2 - VISUAL DESIGN + UX]
        Loading skills: ux, ui-design, frontend-design
        
        [Creates working UI with mock data showing:]
        - Dashboard with urgent section (overdue tasks)
        - Projects list with status indicators
        - Project detail with tabs (tasks, materials, budget)
        - Crew schedule view ← Included because you added it
        - Quick-add floating button
        
        I built the 5 screens we agreed on. 
        Here's how it looks...

[Continues through phases 3-5...]
```

## Tips for Best Results

1. **Be specific about the user** - "Pete, a construction owner checking his phone between job sites" is better than "a user"

2. **Review the Feature Outline carefully** - This is your cheapest chance to add/remove features

3. **Let Phase 2 iterate** - This is the cheap time to make visual changes. Take your time here.

4. **Trust the checkpoints** - Each phase asks for approval. Don't skip ahead.

5. **Use /quick for small stuff** - Not everything needs the full workflow

## Troubleshooting

**"Claude built the wrong features"**
- In V8.3, you should see the Feature Outline before any building starts
- If you approved the outline and it's still wrong, say "Let's revisit the Feature Outline"

**"The UI looks too basic/generic"**
- The frontend-design skill should prevent this
- Ask Claude to "make it look more professional, less like a template"

**"It skipped the Feature Outline"**
- Say "Before we build, let's agree on the Feature Outline first"

**"It's building backend before showing me the UI"**
- V8.3 is frontend-first. Say "Let's see the visual design with mock data first"

**"Tests are being written too early"**
- Tests should only appear in Phase 4. Remind Claude of the V8.3 workflow

## Version History

| Version | Key Change |
|---------|------------|
| V8.3 | Feature Outline checkpoint in Phase 1 |
| V8.2 | Frontend-first workflow, UX skill, context anchoring |
| V8.1 | Security gates, regression protection |
| V8.0 | 5-phase workflow, skills system |

## File Structure

```
your-project/
├── CLAUDE.md                 # Project config (edit this!)
├── .claude/
│   ├── commands/             # /build, /fix, /quick, etc.
│   │   ├── build.md
│   │   ├── fix.md
│   │   ├── quick.md
│   │   └── ...
│   ├── skills/               # Domain expertise
│   │   ├── spec/SKILL.md     # Updated with Feature Outline
│   │   ├── ux/SKILL.md
│   │   ├── ui-design/SKILL.md
│   │   ├── frontend-design/SKILL.md
│   │   ├── tdd/SKILL.md
│   │   └── ...
│   ├── agents/               # Specialized agents
│   │   ├── initializer.md
│   │   ├── fixer.md
│   │   └── ...
│   ├── hooks/                # Automation scripts
│   │   └── *.sh
│   └── state/                # Runtime state
├── .tasks                    # Task queue for /batch
└── .gitignore
```

## Contributing

This is a personal workflow system, but if you have improvements, the key files to modify are:

- `.claude/commands/build.md` - The main workflow
- `.claude/skills/spec/SKILL.md` - Feature Outline lives here
- `CLAUDE.md` - Documentation and phase rules

## License

MIT - Use however you'd like.

---

Built for vibe coders who'd rather describe what they want than write specs. 🎸
