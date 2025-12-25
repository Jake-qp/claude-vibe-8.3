---
name: spec
description: Create feature specifications with user context and feature outline
phase: 1
artifact: "[feature].spec"
---

# Spec Skill

Create clear, testable specifications with deep user understanding and explicit feature agreement.

## V8.3 Key Change

Specifications now include a **Feature Outline** that must be approved before Phase 2. This catches misalignment BEFORE any UI work begins.

**The Phase 1 Sequence:**
1. Capture user context (who, device, goals, mental model)
2. **Present Feature Outline + Key Flows for approval** ← NEW
3. Confirm acceptance criteria
4. Create .spec file with everything documented

## User Context Questions

Ask these questions FIRST to understand the user:

| Question | Why It Matters |
|----------|----------------|
| Who is the primary user? | Determines language, complexity, features |
| What's their device/context? | Mobile needs larger tap targets, offline support |
| What are their top 3 goals? | Drives information hierarchy |
| What mental model do they have? | Determines navigation, terminology |
| What questions need answered at a glance? | Shapes the dashboard/home screen |

## Feature Outline (REQUIRED CHECKPOINT)

**After capturing user context, BEFORE writing acceptance criteria:**

Present the Feature Outline to the user and get explicit approval.

### Template to Present

```markdown
## 📋 Proposed Feature Outline

Based on [User]'s goals ([goal 1], [goal 2], [goal 3]), here's what I'm planning to build:

### Screens/Pages
1. **[Screen 1]** - [What it shows, why it matters]
2. **[Screen 2]** - [What it shows, why it matters]  
3. **[Screen 3]** - [What it shows, why it matters]
[3-7 screens typical]

### Key User Flows
1. **[Flow 1]:** [User] opens app → [step] → [outcome]
2. **[Flow 2]:** [User] wants to [goal] → [step] → [outcome]
3. **[Flow 3]:** [User] needs to [action] → [step] → [outcome]
[3-5 flows typical]

### Out of Scope (for this build)
- [Feature not included]
- [Feature not included]
- [Feature not included]

---

**Does this match what you're envisioning?** 
- ✅ Looks good, proceed
- ➕ Add: [feature I forgot]
- ➖ Remove: [feature I don't need]
- 🔄 Change: [something is wrong]
```

### Why This Matters

| Without Feature Outline | With Feature Outline |
|------------------------|---------------------|
| Claude infers screens from goals | User sees exactly what will be built |
| Misalignment discovered in Phase 2 (after UI work) | Misalignment discovered in Phase 1 (before any code) |
| Scope is implicit | Scope is explicit (Out of Scope documented) |
| User surprised by missing features | User explicitly approved/declined features |

### Outline Approval Rules

**DO NOT proceed to Phase 2 until user confirms the outline.**

- User says "looks good" → Proceed
- User adds features → Update outline, re-confirm
- User removes features → Move to Out of Scope
- User is confused → Ask clarifying questions

## Required Artifact

You MUST create a `.spec` file with this structure:

```markdown
# Feature: [Name]

## User Context

### Primary User
- **Who:** [Name or type - be specific, e.g., "Pete, a construction company owner"]
- **Context:** [When/where do they use this? What device?]
- **Experience Level:** [Tech-savvy? Busy? On-the-go?]

### Top Goals (Priority Order)
1. [Most critical goal - what question must be answered at a glance?]
2. [Second priority]
3. [Third priority]

### Mental Model
[How does this user think about the domain? What concepts do they already know?]

Example: "Pete thinks in terms of Projects containing Tasks and Materials. 
Each project has a Client and Budget. Crew members work on tasks."

### Key Questions
What does this user need to know at a glance?
- [Question 1, e.g., "What's on fire? (overdue tasks, over-budget projects)"]
- [Question 2, e.g., "What do I need to do today?"]
- [Question 3, e.g., "How is project X doing?"]

---

## Feature Outline (Approved)

### Screens
1. **[Screen 1]** - [Purpose]
2. **[Screen 2]** - [Purpose]
3. **[Screen 3]** - [Purpose]

### Key User Flows
1. [Flow 1]
2. [Flow 2]
3. [Flow 3]

### Out of Scope
- [Explicitly excluded feature 1]
- [Explicitly excluded feature 2]

---

## User Story
As a [user type]
I want to [action]
So that [benefit]

## Acceptance Criteria
- [ ] AC1: [Testable criterion tied to outline]
- [ ] AC2: [Testable criterion tied to outline]
- [ ] AC3: [Testable criterion tied to outline]

## Edge Cases
- [Edge case]: [Expected behavior]

## Success Definition
We'll know this works when: [observable outcome tied to user goals]
```

## Good vs Bad Criteria

✅ "User can see which projects are over budget at a glance"
❌ "Budget tracking works"

✅ "Overdue tasks show a red indicator that's visible from the list view"
❌ "Tasks show status"

✅ "User can add a quick note without leaving the current screen"
❌ "Note creation exists"

## Feature Discovery

After the outline is approved, prompt for common requirements:

**Ask the user:**
> "For a [type of app], you'll typically need some of these. Which should we include?"
> - [ ] User accounts / authentication
> - [ ] Data persistence (save between sessions)
> - [ ] Mobile responsiveness
> - [ ] Offline capability
> - [ ] Search / filtering
> - [ ] Export (PDF, CSV)
> - [ ] Notifications / alerts
> 
> "Anything else I'm missing?"

Include confirmed requirements in the acceptance criteria. Mark declined items as "Out of Scope."

## CRUD Completeness Check

For each data entity in the approved outline, confirm which operations are needed:

| Entity | Create | Read | Update | Delete | Archive |
|--------|--------|------|--------|--------|---------|
| [Entity 1] | ✅/❌ | ✅/❌ | ✅/❌ | ✅/❌ | ✅/❌ |
| [Entity 2] | ✅/❌ | ✅/❌ | ✅/❌ | ✅/❌ | ✅/❌ |

**Common gaps to catch:**
- Create without Delete (how do users fix mistakes?)
- Read without Update (can users edit after creating?)
- Delete without Archive (is hard delete safe? undo needed?)

Include confirmed operations in acceptance criteria.

## Iterative Builds (Existing Spec)

If a `.spec` file already exists for this project:

1. **Read the existing spec first**
2. **Present additions as a delta:**
   ```
   Your current app has: [existing screens/flows]
   
   For this new feature, I'm proposing to add:
   - [New screen or flow]
   - [Modification to existing screen]
   
   Does this fit with what you have in mind?
   ```
3. **Update the .spec file** with approved additions

## Phase 1 Constraint

In Phase 1, you create ONLY the .spec file:
- ❌ No code
- ❌ No design docs
- ❌ No components
- ✅ Only the specification with user context AND approved outline

## Exit Checklist

- [ ] User context captured (who, device, goals, mental model)
- [ ] Feature Outline presented and **explicitly approved by user**
- [ ] All screens and flows documented
- [ ] Out of Scope documented
- [ ] Acceptance criteria are testable
- [ ] Edge cases identified
- [ ] .spec file created with all sections
- [ ] Ready for Phase 2 (Visual Design)
