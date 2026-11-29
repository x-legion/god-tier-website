---
name: god-tier-website showcase
colors:
  surface: '#F7F7F4'
  on-surface: '#15171A'
  surface-2: '#ECECE6'
  on-surface-2: '#15171A'
  surface-dark: '#0E1013'
  on-surface-dark: '#F2F3F0'
  surface-dark-2: '#171A1E'
  on-surface-dark-2: '#F2F3F0'
  muted: '#5B6068'
  on-muted: '#FFFFFF'
  accent: '#2E6B4F'
  on-accent: '#FFFFFF'
  accent-soft: '#DDEDE3'
  on-accent-soft: '#173525'
  accent-dark: '#B8F28A'
  on-accent-dark: '#0E1013'
  ring: '#B24C00'
  ring-dark: '#FFB648'
  border: '#C9CDC7'
  border-dark: '#343A40'
  success: '#2E6B4F'
  warning: '#9A5B00'
  danger: '#A3322A'
typography:
  display: 'ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto, sans-serif'
  text: 'ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto, sans-serif'
  mono: 'ui-monospace, SFMono-Regular, "Cascadia Code", Menlo, monospace'
  step--1: '14px'
  step-0: '16px'
  step-1: '20px'
  step-2: '28px'
  step-3: '40px'
  step-4: '56px'
  step-5: '80px'
spacing:
  base: '4px'
  1: '4px'
  2: '8px'
  3: '12px'
  4: '16px'
  6: '24px'
  8: '32px'
  12: '48px'
  16: '64px'
  24: '96px'
rounded:
  knob: '4px'
  small: '4px'
  medium: '8px'
  large: '12px'
components:
  button:
    background: '{colors.accent}'
    color: '{colors.on-accent}'
    radius: '{rounded.small}'
    min-height: '44px'
  button-hover:
    background: '{colors.on-surface}'
    color: '{colors.surface}'
  button-focus:
    outline: '2px solid {colors.ring}'
    outline-offset: '3px'
  code-block:
    background: '{colors.surface-dark}'
    color: '{colors.on-surface-dark}'
    radius: '{rounded.medium}'
  gate-tick:
    border: '1px solid {colors.border}'
    active-fill: '{colors.accent-soft}'
    active-ink: '{colors.accent}'
  nav-link:
    color: '{colors.muted}'
    active-color: '{colors.on-surface}'
---

# DESIGN.md — god-tier-website showcase

## Overview

Audience: developers and designers who want one copyable command and a credible standard for award-tier website work. Primary task: understand the skill, install it in one line, and find a usable prompt example. Three adjectives: **precise, calm, credible**. Primary direction: **minimalist/editorial**, with one borrowed element — Stripe Docs' left-side document rail — used for orientation, not decoration.

Named model default before override: coding models tend toward cream grounds, serif display faces and muted terracotta accents. That prior suits portfolios but fights a developer-tool surface. It is overridden here with concrete tokens: graphite/paper neutrals, a signal-green accent, system sans display, mono labels, 4px radius knob, flat borders and no shadows.

Reference anchors, read 2026-11-28:
- Linear (`https://linear.app`) — borrowed: tight information hierarchy and restrained status language.
- Stripe Docs (`https://docs.stripe.com/`) — borrowed: left document rail and task-first grouping.
- Vercel Docs (`https://vercel.com/docs`) — borrowed: code-forward command blocks and short task cards.
- Ordinary baseline: a generic AI landing page with gradient hero, three equal cards and unspecific motion. Rejected: gradient hero, uniform card row, decorative blobs, stacked eyebrows.

## Signature Element

The **Q-gate ledger**: ten typographic cells labelled Q1–Q10, always tied to the real gate contract. It appears in the hero as a compact strip and on the gates page as a full ledger with evidence states. It earns its place because the gates are the product's actual value, not ornament. No marquee, parallax or ticker competes with it.

## Colors

Light theme uses 60% `surface`, 30% `surface-2`, 10% `accent` and semantic states. Dark theme redefines the same role names under `[data-theme="dark"]`; components never branch. Body text pairs only with its declared on-surface token. Accent appears on the primary button, active gate ticks, links and focus-relevant marks — never as a full background. Focus ring is its own token so it stays visible on accent fills.

Contrast floor: WCAG AA, 4.5:1 body and 3:1 large text. Component pairs declared in front matter are the only permitted pairs.

## Typography

Display and text share one deliberately chosen system sans stack with tabular figures for numbers; mono is reserved for commands, gate labels and metadata. Modular scale runs 14/16/20/28/40/56/80px. Body line-height 1.6; display line-height 1.05 with -0.035em tracking. No external font requests. CJK is not a target locale in this build; if added later, body floor becomes 14px with 1.7 line-height.

## Layout

Base unit 4px. Content max-width 1120px, gutters 24px at mobile and 32px at desktop. Breakpoints: 720px for two-column sections, 1024px for the docs rail. The document owns scroll; no nested scroll containers except code blocks, which are named and keyboard-scrollable. Footer groups links by task: Install, Learn, Verify, Project.

## Elevation & Depth

No shadows, no blur, no gradients. Depth comes from 1px borders and surface layers. One deliberate exception: the primary button inverts to solid ink on hover, which is a state change, not elevation.

## Shapes

One radius knob: `--radius: 4px`. Small 4px for controls and gate cells, medium 8px for code blocks, large 12px for the outer shell of example sections. No pill buttons.

## Components

Reusable primitives: site header with skip link and nav, task card, code block with copy button, gate tick, evidence table, theme toggle, search filter, footer link group. Each primitive has default, hover, focus-visible, active and disabled states. Async-like states: copy button has idle/copied/error; search has empty with a clear control; no form submits remote data, so loading and server-error states are not applicable and are recorded here rather than omitted.

## Motion & Interaction

One signature: **gate tick reveal** — `translateY(8px)` to `0` plus opacity `0` to `1`, 220ms `cubic-bezier(.2,.7,.2,1)`, triggered once by a native `IntersectionObserver`. It communicates which gate evidence has entered the reading context. Micro-interactions: 140ms `ease-out` for hover and copy feedback. Theme change: 160ms color-only transition. No page transitions, no scroll-linked interpolation, no rAF loop. Text opacity never drops below 1 after the reveal ends; reduced-motion branch renders all elements in final state with no transform or opacity animation.

## Do's and Don'ts

Do: lead with the install command; show real gate labels; keep code blocks copyable and keyboard-focusable; use dense but readable metadata; keep one primary action per section. Don't: gradient hero, glass cards, cyan-to-purple blends, three uniform cards where one item leads, bounce easing, stacked eyebrow/title/description on every section, invented customer logos or unsourced numbers, or 01/02/03 numbering where no order exists.

## Accessibility Constraints & Accepted Debt

Keyboard path reaches every link, button, copy control and search input in DOM order. Focus ring is visible on every interactive surface and never covered by the sticky header. Primary touch controls are at least 44px; secondary targets at least 24px. 320px reflow has no page-level horizontal scroll. All content is visible without JavaScript; JS only enhances theme, copy and reveal. Accepted debt: no live field Core Web Vitals p75 data exists for a brand-new site; lab diagnostics are reported as lab, not field.

## Research Log

- `god-tier-website` v4.0 skill — took Q1–Q10, U1–U12, M1–M12 and the anchor/provenance/visual-loop contract.
- `omh-frontend` taste foundations — took the named-default override rule and anti-slop review prompts.
- `omh-frontend` design-system-contract — took token front matter, section order and state inventory requirements.
- `omh-frontend` screenshot loop — took 1440/768/375 capture and triage procedure.
- `omh-frontend` mobile density gate — took the 390px first-screen measurement and no-sideways-scroll rule.
- Live anchors: Linear, Stripe Docs and Vercel Docs, fetched 2026-11-28. Only structural patterns listed in Overview were borrowed; no text, logo or layout was copied.
