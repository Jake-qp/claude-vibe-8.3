---
name: ui-design
description: Professional visual design and design system patterns
phase: 2
artifact: DESIGN-SYSTEM.md
---

# UI Design Skill

Create professional, polished interfaces that look like production SaaS products.

## Design Quality Standards (Non-Negotiable)

Your UI must look like a **professional SaaS product**, not a prototype.

This is not optional. Generic, basic UI is a failure.

## Visual Hierarchy

| Priority | Treatment |
|----------|-----------|
| Primary (most important) | Largest, boldest, most prominent |
| Secondary | Medium size, visible but not dominant |
| Tertiary | Smaller, muted, supporting |

**Rule:** The most important information is the most prominent. Use size, weight, color, and space to create hierarchy.

## Spacing System

Use a consistent 4px base scale:

| Token | Pixels | Usage |
|-------|--------|-------|
| xs | 4px | Tight grouping |
| sm | 8px | Related elements |
| md | 12px | Standard padding |
| base | 16px | Component padding |
| lg | 24px | Section spacing |
| xl | 32px | Major sections |
| 2xl | 48px | Page sections |
| 3xl | 64px | Hero spacing |

**Rule:** Related items have less space. Groups are separated by more space.

## Color

| Category | Usage | Examples |
|----------|-------|----------|
| Primary | Actions, emphasis, links | Buttons, selected states |
| Muted | Secondary information | Timestamps, metadata |
| Background | Page, cards | Subtle differentiation |
| Border | Separation | Cards, inputs, dividers |
| Error | Problems | Red, not too bright |
| Success | Confirmations | Green, subtle |
| Warning | Caution | Amber/yellow |

**Rules:**
- Minimum 4.5:1 contrast for text
- Don't rely on color alone (use icons, text)
- Restrained palette (2-3 main colors + neutrals)

## Polish Details

### Shadows
- Subtle shadows for depth (not flat, not over-shadowed)
- Multiple shadow levels: sm, md, lg for elevation
- Consistent shadow direction

### Corners
- Consistent border-radius (pick one: 4px, 6px, or 8px)
- Use same radius throughout
- Larger elements can have proportionally larger radius

### Transitions
- State changes: 150-200ms
- Content reveals: 200-300ms
- No jarring instant changes
- Use ease-out for most transitions

### Hover States
- Every clickable element has visible hover
- Subtle but noticeable change
- Consistent pattern (darken, lift, or color shift)

## States (Every Component Must Have)

| State | Visual Treatment |
|-------|------------------|
| Default | Normal appearance |
| Hover | Subtle indication of interactivity |
| Active/Pressed | Clearly pressed/selected |
| Focus | Visible focus ring (accessibility) |
| Disabled | Muted, non-interactive |
| Loading | Spinner or skeleton, obvious |
| Error | Red border/text, error message |
| Empty | Helpful guidance, not broken look |

## Avoid Generic AI Aesthetics

❌ **DO NOT:**
- Purple/blue gradients on white (the AI cliché)
- Rainbow of colors with no hierarchy
- Every element has a drop shadow
- Generic stock-photo feel
- Default Tailwind colors without customization
- Overly bright, saturated colors everywhere
- Cookie-cutter layouts from templates
- Inter font as default (unless intentional)

✅ **DO:**
- Restrained color palette (2-3 colors + neutrals)
- Intentional whitespace
- Clear visual hierarchy
- Feels like a real product someone would pay for
- Distinctive typography choices
- Contextual design that fits the domain

## Design System Foundation

Create or update DESIGN-SYSTEM.md:

```markdown
# Design System

## Colors
| Token | Value | Usage |
|-------|-------|-------|
| --primary | #[value] | Buttons, links, emphasis |
| --primary-hover | #[value] | Hover states |
| --background | #[value] | Page background |
| --surface | #[value] | Cards, elevated content |
| --foreground | #[value] | Primary text |
| --muted | #[value] | Secondary text |
| --border | #[value] | Borders, dividers |
| --error | #[value] | Error states |
| --success | #[value] | Success states |
| --warning | #[value] | Warning states |

## Typography
| Style | Size | Weight | Line Height | Usage |
|-------|------|--------|-------------|-------|
| h1 | 2.25rem | 700 | 1.2 | Page titles |
| h2 | 1.5rem | 600 | 1.3 | Section headers |
| h3 | 1.25rem | 600 | 1.4 | Card titles |
| body | 1rem | 400 | 1.5 | Body text |
| small | 0.875rem | 400 | 1.5 | Captions, metadata |

## Spacing Scale
4, 8, 12, 16, 24, 32, 48, 64 px

## Border Radius
- sm: 4px
- base: 6px
- lg: 8px
- full: 9999px (pills)

## Shadows
- sm: 0 1px 2px rgba(0,0,0,0.05)
- base: 0 1px 3px rgba(0,0,0,0.1)
- md: 0 4px 6px rgba(0,0,0,0.1)
- lg: 0 10px 15px rgba(0,0,0,0.1)

## Components
[Document component patterns as you build]
```

## Component Checklist

For each component, verify:

- [ ] Follows design system tokens
- [ ] Has ALL states (default, hover, active, disabled, loading, error, empty)
- [ ] Keyboard accessible (focus visible)
- [ ] Mobile responsive
- [ ] Visual hierarchy is clear
- [ ] Spacing is consistent
- [ ] Transitions are smooth

## Quality Self-Check

Before completing Phase 2, ask:

1. "Would a user pay for this?" - If it looks like a prototype, it fails
2. "Is there clear visual hierarchy?" - Can you tell what's most important?
3. "Are the interactions obvious?" - Buttons look like buttons?
4. "Does it feel polished?" - Shadows, spacing, transitions all refined?
5. "Is it distinctive?" - Not generic template look?

## Exit Criteria

- [ ] DESIGN-SYSTEM.md exists with tokens
- [ ] Color palette is restrained and professional
- [ ] Typography scale is defined and consistent
- [ ] All components have all states
- [ ] No generic AI aesthetics
- [ ] Looks like a product users would pay for
