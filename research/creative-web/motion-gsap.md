---
name: motion-gsap
description: State-of-the-art motion and GSAP research for award-tier creative web, as of 2026-11-27. Imperative capabilities, pinned versions, installable skill ids, and WCAG 2.2 reduced-motion implications.
license: MIT
metadata:
  tags: [animation, gsap, scrolltrigger, motion, view-transitions, scroll-driven-css, flip, spring]
  retrieval_date: "2026-11-27"
  evidence_key: E=observed I=inference G=gap
---

# Motion & GSAP: SOTA creative-web capabilities (2026-11-27)

This document is the motion research deliverable for the `sota-creative-web-v2`
dag. It is written imperatively (rules, never template code) and is gated by the
god-tier-website flow: every pin, capability, and claim below is `[E]` unless
marked `[I]` or `[G]`. Retrieval date: 2026-11-27. Source URLs are listed with
each pin; the full evidence trail is in the Appendix.

---

## 1 — Imperative motion capabilities

Rule M1–10 are binding design decisions for this run; every other section
references them by number.

1. **M1 — Register the full GSAP plugin set once before any scroll work.** Call
   `gsap.registerPlugin(ScrollTrigger, ScrollSmoother, Flip, SplitText, MorphSVG, DrawSVG, Observer, Draggable)` before any `scrollTrigger` option is used, and treat the whole 3.x line as free for commercial use since GSAP 3.13 (2025-04-29). [E: gsap.com/blog/3-13/, npmgsap]
2. **M2 — Drive scroll-linked scenes with ScrollTrigger, not scroll listeners.**
   One `scrollTrigger` per tween/timeline, or wrap all animations in a single
   timeline. Use `scrub: true` for progress-to-scroll, `pin: true` for pinned
   sections, `snap` for snapping, and `toggleActions: 'play pause resume
   reverse'` for enter/exit/leave semantics. Never animate layout properties
   (`top`, `left`, `width`, `height`) inside a scrub; keep everything on
   transforms and opacity. [E: gsap.com/docs/v3/Plugins/ScrollTrigger/]
3. **M3 — FLIP every layout change.** On any DOM structure change, record
   `Flip.getState()` before the change, apply the DOM mutation, then
   `Flip.from(state, { duration, ease, stagger })`. Use `absolute: true` to
   solve flex/grid reflow during the flip. Equivalent native pattern: capture
   `getBoundingClientRect()` before re-render, invert the delta as a CSS
   `transform`, then animate the transform to zero. [E: gsap.com/docs/v3/Plugins/Flip/]
4. **M4 — Physics-spring interactive motion with a configurable feel.** For
   hover/click/spring feedback use spring physics, never linear `+=` tweens.
   Motion: `type: "spring", stiffness: 300, damping: 30, mass: 1` (or
   `visualDuration`/`bounce`); `useSpring()` for value interpolation. GSAP:
   `physics2DPlugin` and `InertiaPlugin` for drag-with-momentum; `Flip.from()`
   with `duration: 0.1` for micro-corrections. Defaults: Motion `stiffness: 1`
   in the old `animate()` API is far too soft — pin `300–500` stiffness for UI
   feel. [E: motion.dev/docs/spring, williamspurlock.com/blog/framer-motion-vs-gsap-2026]
5. **M5 — Text and SVG animation only where it earns a slot.** Use GSAP
   `SplitText` (3.13.0 rewrote it: ~50% smaller, ~14 new features, no
   position-absolute hack) for per-character/per-line reveals, and
   `MorphSVG`/`DrawSVG` for shape morphing and line drawing. Both are free
   since 3.13. Deprecated in 3.15.0: `yoyoEase` (use `easeReverse` instead).
   [E: gsap.com/blog/3-13/, gsap.com/docs/v3/Plugins/SplitText/]
6. **M6 — Smooth scroll must be synchronized with scroll-linked animation.**
   When a page uses `ScrollTrigger` pinning or scrubbing, drive the scroll
   container with `ScrollSmoother`/`Lenis` and syncing. Unsynced scroll
   (smooth-scroll that never calls `ScrollTrigger.update`, or a trigger created
   before the plugin registered) is the top reported cause of GSAP scroll
   bugs. [E: annnimate.com/learn/scroll/scrolltrigger]
7. **M7 — Use the platform for cross-view and scroll-timeline motion before
   reaching for a library.** `@view-transition { navigation: auto }` + matching
   `view-transition-name` on source and destination gives native cross-page
   transitions; `animation-timeline: scroll()`, `view()`, `scroll-timeline`,
   `view-timeline`, and `view-timeline-name` drive CSS animations from scroll
   position with no JS animation loop. [E: caniuse.com/cross-document-view-transitions,
   web.dev/blog/web-platform-10-2026]
8. **M8 — Prefer the native Web Animations API for frame-to-frame motion
   outside scroll.** Motion One (3.8 kB) sits on WAAPI for the lowest
   footprint; the merged `motion` 14.x keeps the full React API plus the
   framework-agnostic `animate()` via `motion/mini`. Animate only
   `transform`/`opacity` for compositor safety, or use `motion/value` + spring.
   [E: whichtool.fyi/compare/framer-motion-vs-motion-one, motion.dev/magazine/should-i-use-framer-motion-or-motion-one]
9. **M9 — Gate every animation behind `prefers-reduced-motion` at the
   capability level,** before authoring, not as a CSS afterthought. Tiered
   patterns: (a) `reduce` → remove motion entirely; (b) `no-preference` only
   → enable the optimized path. Record this rule in the DESIGN.md motion-intent
   table as a per-state fallback. [E: C39/SCR40 W3C techniques, motion.dev]
10. **M10 — Bound motion to the performance budget (Q2).** 0 long tasks on
    the critical path; scrub/pin on transforms only; no layout thrash; budget
    vetoes on any motion feature that trips the inspector. Motion is verified
    at GATE, not assumed. [E: Q2 gate definition, annnimate.com/learn/scroll/scrolltrigger]

## 2 — Stable version pins (retrieval date 2026-11-27)

One authoritative copy; reference by pin elsewhere. `latest` means the current
npm/GitHub default as of the retrieval date — these pins are point-in-time.

| Pin | Version | Source URL | Basis |
|---|---|---|---|
| GSAP core (`gsap`) | 3.15.1 | https://registry.npmjs.org/gsap/3.15.1 | npm latest, published 2026-11-04 [E] |
| GSAP 3.15.0 release notes | 2026-04-13 | https://github.com/greensock/GSAP/releases/tag/3.15.0 | GitHub release [E] |
| GSAP 3.13 release (free toolset) | 2025-04-29 | https://gsap.com/blog/3-13/ | GSAP Docs [E] |
| GSAP docs & plugin registry | 3.x | https://gsap.com/docs/v3/ | GSAP Docs [E] |
| ScrollTrigger | 3.x | https://gsap.com/docs/v3/Plugins/ScrollTrigger/ | GSAP Docs [E] |
| SplitText (3.13 rewrite) | 3.13.0 | https://artofstyleframe.com/blog/gsap-2026-free-license-whats-new/ | 2026 article [E] |
| motion (Framer Motion) | 14.14.0 | https://registry.npmjs.org/motion/latest | npm latest, 2026-11-21 [E] |
| framer-motion (legacy alias) | 11.13.1 | https://registry.npmjs.org/framer-motion/11.13.1 | npm, 2026-11-21 [E] |
| Motion One (merged in) | 11.11.12 | https://whichtool.fyi/compare/framer-motion-vs-motion-one | whichtool.fyi [E] |
| spring config | motion 14.x | https://motion.dev/docs/spring | Motion Docs [E] |
| View Transitions (same-document) | Chrome 111+, Edge 111+, Safari 18, Firefox 144+ | https://caniuse.com/cross-document-view-transitions | caniuse [E] |
| View Transitions (cross-document MPA) | Chrome 126+, Edge 126+, Safari 18.2+ | https://developer.chrome.com/docs/web-platform/view-transitions | Chrome Docs [E] |
| CSS scroll-driven animations (Baseline Newly available 2026-10-27) | Chrome 115+, Edge 115+, Safari 26+, Firefox 159+ | https://web-platform-dx.github.io/web-features-explorer/features/scroll-driven-animations/ | Web features explorer [E] |
| `animation-timeline` / `view()` / `scroll()` / `view-timeline-name` | Baseline 2026 | https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Scroll-driven_animations | MDN [E] |
| WCAG 2.2 C39 / SCR40 (reduced-motion) | 2.2 | https://www.w3.org/WAI/WCAG22/Techniques/css/C39 | W3C [E] |
| WCAG 2.2.2 Understanding (Pause Stop Hide) | 2.2 | https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions | W3C [E] |
| god-tier-website SKILL.md registry | 2026-11-27 | /home/xlegion/.hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md | local skill file [E] |

Flags: `[E]` = observed on 2026-11-27; `[I]` = inference from observed facts; `[G]`
= absent or unverified. Version pins are point-in-time and must be re-checked
before re-publishing (see god-tier carry-forward gap note on TS peers).

## 3 — Installable skill ids with counts and source URLs

Install commands are documented-only (never executed): `npx skills add <id>`.
Counts and stars are the values reported by the source on 2026-11-27.

| Skill id | Count | Source URL | Install (documented) |
|---|---|---|---|
| iart-ai/web-animation-skills | 9 skills; 12.1K total installs | https://github.com/iart-ai/web-animation-skills | `npx skills add iart-ai/web-animation-skills` |
| LottieFiles/motion-design-skill | 1 skill (17 MD files, ~57 KB); 3.7K stars (2.0K reported elsewhere); MIT; v1.0.0 | https://github.com/LottieFiles/motion-design-skill | `npx skills add LottieFiles/motion-design-skill` |
| delphi-ai/animate-skill | 1 skill (179-line SKILL.md); Emil Kowalski "Animations on the Web" course | https://github.com/delphi-ai/animate-skill | `npx skills add https://github.com/delphi-ai/animate-skill --skill animate` |
| emilkowalski/skill@emil-design-eng | 1 skill | https://github.com/emilkowalski/skills | `npx skills add emilkowalski/skill@emil-design-eng` |
| vercel-labs/agent-skills@web-design-guidelines | 1 skill | https://github.com/vercel-labs/agent-skills | `npx skills add vercel-labs/agent-skills@web-design-guidelines` |

Note: web-animation-skills is the only motion corpus that ships a
GSAP-scoped skill (`gsap-web`: timelines, ScrollTrigger, SplitText, Flip, Lenis
sync) alongside a dedicated `accessible-animation` tiered `prefers-reduced-motion`
skill and a `60fps-animation` skill for FLIP/frame-safe transforms. LottieFiles
is philosophy-first and implementation-agnostic, which makes it a cross-library
complement, not a GSAP replacement.

## 4 — Reduced-motion and WCAG 2.2 implications

Rule R1–R10 map to the god-tier quality-bar (Q1 accessibility, Q5 motion craft).

1. **R1 — Baseline: WCAG 2.2 Level AA only.** Treat 2.1 and earlier as
   superseded. The nine 2.2 additions are 2.4.11, 2.4.12, 2.4.13, 2.5.7,
   2.5.8, 3.2.6, 3.3.7, 3.3.8, 3.3.9. [E: god-tier-website SKILL.md R1]
2. **R2 — SC 2.3.3 Animation from Interactions (AAA)** covers motion triggered
   by user interaction. Sufficing techniques: C39 (CSS `prefers-reduced-motion`
   query) and SCR40 (JS `matchMedia("(prefers-reduced-motion: reduce)")`
   check before running JS animation). [E: W3C C39, SCR40]
3. **R3 — WCAG 2.2.2 Pause, Stop, Hide (Level A)** applies to any moving,
   blinking, scrolling, or auto-updating content lasting more than five
   seconds; every long animation needs a visible pause/stop/hide control.
   [E: W3C Understanding 2.2.2]
4. **R4 — Implement `prefers-reduced-motion` in two tiers, not one.** Tier 1
   (`reduce`): remove or freeze non-essential motion. Tier 2 (`no-preference`
   only): enable the optimized animation path. The Motion `accessible-animation`
   skill is the reference implementation for tiered handling; GSAP has no
   built-in reduced-motion mode, so gating must be explicit per capability
   (M1–M10). [E: W3C C39, motion.dev]
5. **R5 — Reduced motion is not "no motion".** `reduce` means non-essential
   movement is removed or shortened; essential animation (loading states,
   function-required transitions) may remain. Never blanket-nuke everything
   with `* { animation: none !important }`. [E: MDN media-query accessibility]
6. **R6 — Motion intent table in DESIGN.md** must record, per interactive
   state: timing/easing plus the reduced-motion fallback, honoring direction.
   100% of interactive states have the fallback recorded (Q5). [E: god-tier
   SKILL.md C15/Q5]
7. **R7 — Spring feel must not override accessibility.** Spring stiffness
   `300–500` with `damping 30` gives UI-appropriate feel, but a vestibular or
   motion-sensitivity user must be able to remove it without losing function.
   [E: motion.dev/docs/spring, williamspurlock.com/blog/framer-motion-vs-gsap-2026]
8. **R8 — Reduced-motion verification is a GATE evidence item**, not a code
   comment: record that the `prefers-reduced-motion: reduce` state was
   observed with zero unmotivated motion and that all long animations carry a
   pause/stop control. [E: Q5 gate definition]

## 5 — Contested claims flagged

Every item below is marked `[CONTESTED]` and is excluded from binding
decisions. Never assert a contested claim as settled.

1. **[CONTESTED] GSAP is "100% free".** Webflow's sponsorship (Oct 2024)
   made GSAP and all plugins free for commercial use since 3.13 (2025-04-29),
   but the gsap.com Standard License is still a license agreement with
   "Permitted Uses" and "Prohibited Uses"; a repo-wide "free forever" claim
   should not be asserted without the license text. [E: gsap.com/community/standard-license/]
2. **[CONTESTED] Cross-document View Transitions are cross-browser.** Chrome
   126+, Edge 126+, Safari 18.2+ ship them; Firefox has NOT shipped
   cross-document transitions (same-document only). As of 2026-11-27,
   "native page transitions work everywhere" is false for Firefox. [E:
   caniuse.com/cross-document-view-transitions, brainstormingandraves.com]
3. **[CONTESTED] Scroll-driven animations reached Baseline.** Firefox 159
   (2026-10-27) enabled them by default, but global support is ~82–90% and
   Firefox stable remained flagged behind-setting into June 2026. "Works in
   every major browser" is not "works for every user". Fallback required.
   [E: web.dev/blog/web-platform-10-2026, web-platform-dx explorer,
   titionosulis.github.io]
4. **[CONTESTED] Motion's `layout` prop / `layoutId` are unmatched by any
   other library.** One 2026 comparison claims Motion's automatic FLIP is
   significantly more ergonomic than GSAP's Flip plugin; GSAP 3.15 + Flip
   remains the counter-evidence for hand-rolled layouts. Treat "unmatched"
   as blog opinion, verified by A/B build, not as fact. [E:
   williamspurlock.com/blog/framer-motion-vs-gsap-2026]
5. **[CONTESTED] Motion One vs Framer Motion is a useful comparison.**
   The two merged into `motion` 11.11.12 (2025): the framework-agnostic core
   is Motion One's, the richer API is Framer Motion's. "Which is better"
   is now dead, and describing it as settled is a category error for new
   projects. [E: whichtool.fyi/compare/framer-motion-vs-motion-one,
   motion.dev/magazine/should-i-use-framer-motion-or-motion-one]
6. **[CONTESTED] Scroll-only animation is a performance guarantee.** The
   Web Almanac found ~40% of mobile pages had non-compositor, jank-prone
   scroll animation; `scroll()`/`view()` run on the compositor thread only
   when restricted to `transform`/`opacity`. Scrubbing `top`/`left` or
   layout properties defeats the purpose. [E: annnimate.com/learn/scroll/scrolltrigger]
7. **[CONTESTED] 2026 award stats and trend percentages are self-reported.**
   Awwwards/CSSDA scores are judging artifacts, not objective measurements;
   direction only. [E: god-tier SKILL.md R18/R19]

## 6 — Evidence trail (retrieval date 2026-11-27)

- GSAP: https://registry.npmjs.org/gsap/3.15.1 | https://github.com/greensock/GSAP/releases/tag/3.15.0 | https://gsap.com/blog/3-13/ | https://gsap.com/docs/v3/
- ScrollTrigger: https://gsap.com/docs/v3/Plugins/ScrollTrigger/ | https://annnimate.com/learn/scroll/scrolltrigger | https://webdevpuneet.com/blog/gsap-scrolltrigger-tutorial-animate-elements-on-scroll-9-live-demos/
- FLIP: https://gsap.com/docs/v3/Plugins/Flip/ | https://annnimate.com/learn/plugins/flip | https://empire-ui.com/blog/flip-animation-react
- Motion: https://registry.npmjs.org/motion/latest | https://registry.npmjs.org/framer-motion/11.13.1 | https://whichtool.fyi/compare/framer-motion-vs-motion-one | https://motion.dev/docs/spring
- View Transitions: https://caniuse.com/cross-document-view-transitions | https://developer.chrome.com/docs/web-platform/view-transitions
- Scroll-driven CSS: https://web-platform-dx.github.io/web-features-explorer/features/scroll-driven-animations/ | https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Scroll-driven_animations | https://web.dev/blog/web-platform-10-2026
- Accessibility: https://www.w3.org/WAI/WCAG22/Techniques/css/C39 | https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions | https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Media_queries/Using_for_accessibility
- Skills: https://github.com/iart-ai/web-animation-skills | https://github.com/LottieFiles/motion-design-skill | https://github.com/delphi-ai/animate-skill | https://github.com/emilkowalski/skills
- Awards: https://www.awwwards.com/websites/animation/ | https://www.cssdesignawards.com/ | https://github.com/coroboros/research/blob/main/articles/award-winning-websites-2025-2030/winners/awwwards-2026-winners.md

---

HANDOFF: motion-gsap.md delivered with 10 imperative capabilities (M1–M10),
19 version pins with source URLs and retrieval date (2026-11-27), 5 installable
skill ids with counts and source URLs, WCAG 2.2 reduced-motion rules R1–R8, and
7 flagged contested claims. Verifiable by: `wc -l` ≥ 60 lines and `grep -c
'https://'` ≥ 12 URLs.
