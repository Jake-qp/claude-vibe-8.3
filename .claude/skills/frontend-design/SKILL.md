---
name: frontend-design
description: Create distinctive, production-grade frontend interfaces that avoid generic AI aesthetics
phase: 2
artifact: Working visual UI
---

# Frontend Design Skill

Create distinctive, production-grade frontend interfaces that avoid generic "AI slop" aesthetics.

## Core Principle

Implement real working code with exceptional attention to aesthetic details and creative choices. No design should look like it came from a template.

## Design Thinking (Before Coding)

Understand the context and commit to an aesthetic direction:

### 1. Purpose
- What problem does this interface solve?
- Who uses it?
- What's the emotional tone? (Serious? Playful? Urgent? Calm?)

### 2. Aesthetic Direction

Pick a direction that fits the context:

| Direction | When to Use |
|-----------|-------------|
| Brutally minimal | Data-heavy tools, developer tools, dashboards |
| Refined/luxury | Premium products, executive dashboards |
| Soft/approachable | Consumer apps, onboarding flows |
| Industrial/utilitarian | Operations tools, admin panels |
| Bold/confident | Brand-forward products, marketing sites |
| Warm/organic | Community apps, creative tools |

**The key is intentionality, not intensity.** Bold maximalism and refined minimalism both work.

### 3. Differentiation

Ask: "What makes this UNFORGETTABLE? What's the one thing someone will remember?"

## Typography

### Avoid
- Inter, Roboto, Arial, system fonts (unless intentional)
- Generic sans-serifs that say nothing

### Instead
- Choose fonts that are beautiful, unique, and contextually appropriate
- Pair a distinctive display font with a refined body font
- Let typography carry personality

**Examples by context:**
- Construction PM app → Sturdy, industrial (e.g., Barlow, Archivo)
- Creative tool → Expressive, warm (e.g., Fraunces, Playfair)
- Developer dashboard → Precise, monospace-influenced (e.g., JetBrains Mono, IBM Plex)
- Premium SaaS → Refined, elegant (e.g., Satoshi, Geist)

## Color & Theme

### Avoid
- Purple gradients on white (THE AI cliché)
- Rainbow palettes with no hierarchy
- Timid, evenly-distributed colors

### Instead
- Commit to a cohesive aesthetic
- Use CSS variables for consistency
- Dominant colors with sharp accents outperform timid palettes
- Dark themes can feel premium; light themes feel approachable

**Color psychology:**
- Blues: Trust, stability (overused - be careful)
- Greens: Growth, health, money
- Oranges/yellows: Energy, urgency, warmth
- Neutrals: Sophistication, lets content breathe

## Spatial Composition

### Avoid
- Predictable centered layouts
- Cookie-cutter grid patterns
- Everything the same size

### Instead
- Unexpected layouts where appropriate
- Asymmetry creates visual interest
- Generous negative space OR controlled density (pick one)
- Grid-breaking elements for emphasis
- Large/small contrast for hierarchy

## Motion & Animation

### Avoid
- Animation everywhere (fatiguing)
- Scattered micro-interactions with no purpose

### Instead
- Focus on high-impact moments
- Well-orchestrated page load with staggered reveals
- Hover states that surprise and delight
- Smooth transitions for state changes (150-300ms)

**Motion library guidance:**
- CSS-only for simple transitions
- Framer Motion for React orchestration
- Focus on entrance/exit animations

## Backgrounds & Visual Details

### Avoid
- Solid white/gray backgrounds only
- No visual texture or depth

### Instead
- Create atmosphere and depth
- Add contextual effects matching the aesthetic:
  - Gradient meshes
  - Subtle noise textures
  - Geometric patterns
  - Layered transparencies
  - Dramatic shadows for depth
  - Grain overlays for warmth

## What NOT to Do (Generic AI Aesthetics)

❌ **The AI Slop Checklist:**
- Purple-to-blue gradient on white background
- Inter or Roboto as the only font
- Identical rounded rectangles everywhere
- Every card has the same drop shadow
- Generic stock-photo placeholder feel
- Rainbow of saturated colors
- Cookie-cutter component library look
- No personality, no memorable element

## What TO Do (Distinctive Design)

✅ **The Memorable Design Checklist:**
- Typography that has personality
- Color palette that fits the domain
- At least one bold design decision
- Intentional use of space
- Consistent but not boring
- States are all designed (not afterthoughts)
- Feels like a real product, not a demo
- Something memorable (even if subtle)

## Implementation Complexity

Match implementation complexity to aesthetic vision:

| Vision | Implementation |
|--------|----------------|
| Maximalist | Elaborate code, extensive animations, rich effects |
| Minimalist | Restraint, precision, careful spacing and typography |
| Refined | Subtle details, perfect alignment, polish in the small things |

**Elegance comes from executing the vision well, not from adding more.**

## Context-Specific Guidance

### Dashboard / Admin Tool
- Data density matters more than decoration
- Clear information hierarchy
- Functional, utilitarian aesthetic
- Typography does the heavy lifting
- Subtle color for status (not rainbow)

### Consumer-Facing App
- Emotional connection matters
- Approachable, warm feel
- Delightful micro-interactions
- Personality in copy and design
- Mobile-first thinking

### B2B / Enterprise
- Professional, trustworthy
- Clean, organized
- Efficient use of space
- Minimal learning curve
- Consistent patterns

## Self-Check Before Completion

1. **Is it distinctive?** Could you describe what makes this unique?
2. **Is it intentional?** Every design choice has a reason?
3. **Is it polished?** Details are refined, not rough?
4. **Is it contextual?** Matches the domain and user?
5. **Is it memorable?** At least one thing someone would remember?

## Exit Criteria

- [ ] Aesthetic direction is clear and intentional
- [ ] Typography is distinctive, not generic
- [ ] Color palette fits the context
- [ ] No generic AI aesthetics present
- [ ] Implementation matches the vision complexity
- [ ] At least one memorable design element
- [ ] Feels like a real product someone would pay for
