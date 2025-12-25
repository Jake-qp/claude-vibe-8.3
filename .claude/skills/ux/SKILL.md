---
name: ux
description: User experience patterns and information architecture
phase: [1, 2]
artifact: User context in spec, UX patterns in UI
---

# UX Patterns Skill

Design experiences that match how users think and work.

## When This Skill Loads

- **Phase 1 (Specification):** Capture user context, goals, mental model
- **Phase 2 (Visual Design):** Apply UX patterns to match user needs

## Phase 1: Capture User Context

Before designing anything, answer these questions:

### The Five Questions

| # | Question | Example Answer |
|---|----------|----------------|
| 1 | Who is the primary user? | Pete, a construction company owner |
| 2 | What device/context? | Phone, checking between job sites |
| 3 | What are their top 3 goals? | 1. What's on fire? 2. What's due today? 3. Quick add |
| 4 | What do they need at a glance? | Overdue tasks, over-budget projects |
| 5 | What's their mental model? | Projects contain Tasks and Materials. Crew works on tasks. |

### Good vs Bad User Context

✅ **Specific:**
```
User: Pete (Owner)
Context: Checking phone between job sites
Goals: 1. "What's on fire?" 2. "What's due today?" 3. "Quick add a note"
Mental Model: Projects → Tasks → Materials, Crew → Tasks
```

❌ **Generic:**
```
User: Business owner
Context: Uses the app
Goals: Manage projects
```

## Phase 2: Apply UX Patterns

Use the captured context to make design decisions.

### Information Architecture

| Principle | How to Apply |
|-----------|--------------|
| Most important = most prominent | User's #1 goal should dominate the dashboard |
| Group related items | Follow user's mental model for grouping |
| Progressive disclosure | Don't show everything at once |
| No memory required | User shouldn't remember things between screens |

### Navigation Patterns

- **3-click rule:** Maximum 3 clicks to any feature
- **Clear location:** Always show "where am I?"
- **Easy escape:** Obvious way to get back/home
- **Primary actions accessible:** Most common actions always visible

### Mobile Considerations

If user context indicates mobile use:

| Pattern | Minimum |
|---------|---------|
| Tap targets | 44px minimum |
| Primary actions | Bottom of screen (thumb zone) |
| Typing | Minimize required input |
| Orientation | Works in portrait |
| Offline | Consider disconnected scenarios |

### Dashboard Design

The user's "Key Questions" from the spec drive dashboard design:

```
User's Key Questions → Dashboard Sections
─────────────────────────────────────────
"What's on fire?"     → Prominent alert section (overdue, over-budget)
"What's due today?"   → Today's tasks section
"How is X doing?"     → Project status cards with key metrics
```

### Flow Design

User's mental model drives navigation structure:

```
Mental Model: Projects contain Tasks and Materials

Navigation Structure:
├── Projects List
│   └── Project Detail
│       ├── Tasks Tab
│       ├── Materials Tab
│       └── Budget Tab
└── Quick Add (floating, always accessible)
```

## UX Patterns Library

### Error Prevention
- Validate inline before submit
- Confirm destructive actions
- Show consequences before proceeding
- Disable invalid actions instead of erroring

### Error Recovery
- Clear explanation of what went wrong
- How to fix it
- Don't lose user's work
- One-click retry where possible

### Empty States
Every list/collection needs an empty state:
- Explain what goes here
- Call-to-action to add first item
- Should feel intentional, not broken

### Loading States
- Show indicator for >200ms operations
- Skeleton screens for content loading
- Don't block entire UI if partial data available
- Optimistic updates for common actions

### Feedback
- Every action has visible response
- Success confirmation for completed actions
- Progress indication for long operations
- Undo for reversible actions

## Context-Specific Recommendations

### If user is "busy/on-the-go"
- Quick actions everywhere
- Minimal required input
- Smart defaults
- One-tap common operations

### If user asks "what's on fire?"
- Alert-style dashboard section
- Color coding for severity (red = urgent)
- Counts and summaries at top level
- One-tap to drill into problems

### If user is "non-technical"
- Simple language, no jargon
- Forgiving interface
- Lots of confirmation
- Helpful empty states

## UX Checklist

Before Phase 2 completion, verify:

- [ ] Dashboard answers user's key questions at a glance
- [ ] Navigation matches user's mental model
- [ ] Primary goals achievable in ≤3 clicks
- [ ] Mobile-friendly if user is mobile
- [ ] Empty states guide user to first action
- [ ] Loading states feel intentional
- [ ] Error states help user recover
- [ ] Information hierarchy matches goal priority

## Exit

Phase 1: User context captured in spec
Phase 2: UX patterns applied to visual design
