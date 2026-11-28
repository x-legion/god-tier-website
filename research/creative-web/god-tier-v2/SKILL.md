---
name: god-tier-website
description: Use for award-tier website builds. One six-phase flow.
license: MIT
metadata:
  tags: [website, ui, ux, frontend, design-system, accessibility, wcag, award-tier]
  retrieval_date: "2026-11-27"
  evidence_key: E=observed I=inference G=gap
  version: "2.0"
---

# God-tier website system

One spine, six phases: DISCOVER → DECIDE → DESIGN → BUILD → GATE → SHIP. Each phase owns one canonical capability and emits one named artifact that is the next phase's entry gate. No capability is used twice; no boilerplate is emitted.

Retrieval date: 2026-11-27. Evidence marks: [E] observed on that date; [I] inference from observed facts; [G] absent or unverified. Every pin, rule and claim below is [E] unless marked otherwise. Install commands in the Appendix are documented-only: record them, never execute them.

## Operating law

1. Emit rules and decisions, never template code. Output is imperatives, gate definitions, connector assignments and named artifacts; code appears only as `file:line` findings. Applies to every phase and gate.
2. One capability per phase, one artifact per phase. A failure mode blocks the handoff rather than degrading it.
3. Dedup invariant: rule texts C1–C64, R1–R21, D1–D7 and Q1–Q8 each appear exactly once, in their home section. Everywhere else — phase maps, gate bars, decision table, constraints, registry, pins and contested ledger — reference them by ID only.
4. Source skill ids appear only in the Appendix registry; body text names capabilities by C/Q number.
5. Mark every unverified claim [G] and exclude it from binding decisions. Never assert a contested claim as settled.
6. Require an authorized problem statement; stop and ask if none exists. Never invent scope.

## Standing rules for this user

These rules apply to every build this user owns, unchanged, regardless of stack or phase:

1. Lean by default: measure and report local payload size on every deliverable; cap third-party assets at one font family; prefer a single low-CPU tab over parallel heavy processes (a plateau from ~10 ffmpeg instances is a real cost the user has observed). [user standing preference]
2. With/without parity: when asked to compare a method or skill, build the with-skill variant and the baseline variant from the same content, persona, and stack; a difference from different content is invalid.
3. No evidence, no PASS: zero critical/serious axe violations with stable rule IDs plus evidence, pass counts reported; no field-CWV, screen-reader session, or UX metric as PASS unless observed [G].
4. Verify, don't assert: visual claims need observed evidence; mobile visual inspection is rate-limited, so prefer programmatic checks (viewport sizes, keyboard, no-JS, reduced motion).
5. When an embedded preview refuses a width override, size the container, not the iframe.

## Flow at a glance

| Phase | Connector | Artifact out | Entry gate |
|---|---|---|---|
| 1 DISCOVER | C4 | Design Brief | Authorized problem statement |
| 2 DECIDE | C1 | Decision Manifest | Brief accepted |
| 3 DESIGN | C5 | DESIGN.md contract | Manifest locked |
| 4 BUILD | C24 | Build Decision Set + preview | DESIGN.md lint-clean |
| 5 GATE | C30 | Gate Report (PASS) | Preview reachable |
| 6 SHIP | C38 | Ship Package (terminal) | PASS + evidence |


## Creative-web phase map (v2)

New capabilities enter the same six phases; their rule text lives once in Canonical capability rules. This table is ID-only.

| Phase | New rule IDs (reference only) |
|---|---|
| 1 DISCOVER | none — creative scope is settled through C4 |
| 2 DECIDE | C48, C50 |
| 3 DESIGN | C42, C48, C51, C54, C55, C60, C63 |
| 4 BUILD | C41, C42, C43, C44, C45, C46, C49, C51, C52, C53, C54, C56, C57, C58, C59, C61, C62, C64 |
| 5 GATE | C47, C49, C59, Q7, Q8 |
| 6 SHIP | none — carry renderer pins and fallback evidence into the Ship Package |

## Two-build compare (with vs without a method or skill)

When the user asks to compare a method, skill, or build with and without something (this user
does this repeatedly), run these steps in order:

1. Freeze identical content, persona, and stack for both variants; if a baseline does not exist,
   build it with the same stack and content, without the skill/MVP and without the specialism.
2. Render both variants and capture evidence at desktop plus mobile (PNGs) before any edit.
3. Run the same automated audit on both (axe-core: zero critical/serious with stable rule IDs;
   report pass counts and the delta) and record it in the comparison.
4. Build the comparison page: two iframes at one shared viewport, desktop/mobile toggle buttons,
   and a side-by-side measured table. If an iframe refuses a width override, size the parent
   container, not the iframe (harness/extension CSS plus flex `min-width:auto` on iframes can
   pin the iframe to the parent width).
5. Record the write-up in COMPARISON.md: measured deltas, which sections were verified, and the
   limitations (what was NOT measured: field CWV, screen-reader sessions, user interviews).
6. Report first, explain never: measured deltas carry the headline, then the sections verified and the limitations. No chatbot openers or closers, no restating the request, no narrating tool calls. [user standing preference]

Scaffold the comparison page from templates/compare-page.html and enforce the lean rule
with scripts/payload-check.sh after each build.

## 1 — DISCOVER

- Purpose: scope the problem, identify users and needs, compose specialist lanes into one executor-neutral brief; settle what and for whom before any aesthetic or stack choice.
- Input: none (root). Trigger = authorized problem statement; otherwise stop and ask.
- Connector: C4 (see Appendix registry).
- Actions:
  1. Restate problem, audience and success context; tag observed [E] and unverified [G].
  2. Derive needs via interviews, personas, journeys or the nearest validation path; no UX-research craft skill [G].
  3. Name the lanes needed (aesthetics, tokens, iconography, motion, build, QA, ship) and lane ownership.
  4. Emit the Design Brief: problem, users, scope boundary, lane map. No visual or stack decisions.
- Entry gate: authorized scope present; no action on an unconfirmed scope.
- Exit gate: named user set, explicit boundary, lane-ownership map; zero scope-changing [G].
- Failure mode: research craft gap; nearest path is business validation, not user research. If needs cannot be grounded, mark BLOCKED: research and stop instead of fabricating personas.
- Handoff → DECIDE: the accepted Design Brief.

## 2 — DECIDE

- Purpose: lock aesthetic, token format, conformance, stack and contested-claim stance so DESIGN has no open choices.
- Input: accepted Design Brief (users, scope, lanes).
- Connector: C1 (see Appendix registry).
- Actions:
  1. Choose one explicit aesthetic direction and record why it fits the users; reject default AI styling (R19–R21: trends are a menu, not evidence; gate each against R1).
  2. Lock token exchange = DTCG 2025.10 stable, labelled "not a W3C Standard" (R6).
  3. Lock conformance = WCAG 2.2 AA built at source (R1, R7); reject R3, R17 and R21.
  4. Lock stack/base from D1–D7 and the version table: React 19.3.1, Tailwind 4.3.5, Next 16.4.6; Vite 8.4.0 for SPA, Astro 7.4.13 for content-first; shadcn CLI 4.23.1 + Radix 1.3.1. No React 20.
  5. Mark contested inputs [CONTESTED] and exclude them from binding decisions; cite no unattributed percentage.
  6. Scope heavy visual effects before committing (C48, C50) and resolve native-vs-library escalation in the creative-web decision section.
  7. Emit the Decision Manifest: direction, token format, conformance, stack pins, component base, contested exclusions, effect-scope decision.
- Entry gate: brief accepted; no decision may contradict it.
- Exit gate: all five decision classes locked with rationale; zero [CONTESTED] items treated as settled; pins match the version table.
- Failure mode: premature consensus on a vendor trend or draft standard. Mark unsupported choices OPEN and exclude them rather than guessing.
- Handoff → DESIGN: the locked Decision Manifest.

## 3 — DESIGN

- Purpose: author the single DESIGN.md contract all code must obey — token taxonomy, icon DNA, motion intent, component inventory.
- Input: locked Decision Manifest (direction, tokens, conformance, stack, base).
- Connector: C5 (see Appendix registry).
- Actions:
  1. Define three-layer token taxonomy primitive → semantic → component (R21); no magic values downstream.
  2. Lint every color token for WCAG 2.2 AA (≥4.5:1 body, ≥3:1 large text/UI); record ratios; declare DTCG 2025.10 (R6).
  3. Define one icon-set DNA (`icons.yaml`) and a motion intent table (state → timing/easing plus reduced-motion fallback) honoring the direction.
  4. Inventory components atomically with keyboard and screen-reader acceptance criteria built in (R7, R8, R21).
  5. Fix the drawing surface and animation idiom per surface (C42, C51, C54, C55, C60, C63); record reduced-motion fallbacks under the v2 constraints section.
  6. Emit DESIGN.md: token layers + contrast proof, icon DNA, motion intent, component inventory with a11y criteria.
- Entry gate: manifest fully locked; no invented values absent from it.
- Exit gate: lint-clean — valid token format, zero failing contrast checks, every interactive state has motion plus reduced-motion fallback, every component has a11y criteria.
- Failure mode: token-spec tool absent [G]. Hand-lint against DTCG 2025.10 and WCAG contrast; never claim tool-generated output. A failing contrast check cannot be waived; revise the token.
- Handoff → BUILD: the lint-clean DESIGN.md contract.

## 4 — BUILD

- Purpose: turn the contract into rendered decisions for an executor — sourcing, native-CSS-vs-headless, performance — without emitting template code.
- Input: lint-clean DESIGN.md contract.
- Connector: C24 (see Appendix registry).
- Actions:
  1. Decide sourcing: pull primitives via CLI + registry (D5), customize into DESIGN.md tokens; default Radix 1.3.1 (D1).
  2. Decide native CSS vs library (D3): native for layout, layout-parent selection and visual state, with fallbacks for Newly-available features; headless primitives only for behavior CSS cannot express (focus, keyboard, ARIA). No Newly-available feature as the sole path for a critical interaction.
  3. Bind the performance budget (Q2) with veto power over features; semantic HTML first, progressive enhancement, working no-JS fallback (R7).
  4. Emit the Build Decision Set with `file:line` directives only; the executor renders the preview.
  5. Bind renderer entry, shader tooling, feature detection and motion plugin registration (C41, C43–C47, C52, C53, C56–C59, C61, C62, C64); record every runtime capability result.
  6. Stand up a local preview (artifact-serving gap [G]: local file + browser only).
- Entry gate: DESIGN.md lint-clean; no decision may contradict the manifest.
- Exit gate: decisions traceable to DESIGN.md tokens; preview reachable in a browser; zero boilerplate emitted by the skill.
- Failure mode: boilerplate drift — emitting scaffold code instead of decisions; reject and re-emit as a rule/decision. Secondary: Newly-available CSS as the only critical-interaction path; require a fallback before exit.
- Handoff → GATE: Build Decision Set + rendered preview surface.

## 5 — GATE

- Purpose: prove the surface against the six measurable gates with observed evidence; return a scored verdict and a binding constraint before anything ships.
- Input: Build Decision Set + reachable preview surface.
- Connector: C30 (see Appendix registry).
- Actions:
  1. Capture across viewports and states (desktop/mobile; default/hover/focus/error/empty/reduced-motion).
  2. Execute Q1–Q8 and attach evidence (rule IDs, screenshots, timings) to one report.
  3. Name the binding constraint and record every accepted tradeoff.
  4. Emit the Gate Report: per-gate scores, PASS / REVISE / BLOCK, binding constraint, evidence, tradeoffs.
- Entry gate: preview reachable and decisions complete; never gate an unrendered surface.
- Exit gate: all eight gates measured with evidence; verdict PASS (no BLOCK, no unresolved REVISE); constraint named, tradeoffs recorded.
- Failure mode: browser-vision/CDP/console capture may be absent [G]; a PASS with no evidence is invalid. Mark unverifiable gates UNVERIFIED and withhold PASS.
- Handoff → SHIP: the evidence-backed Gate Report (PASS only).

## 6 — SHIP

- Purpose: package the approved surface, its evidence and its handoff for reproducible, auditable delivery.
- Input: Gate Report with PASS and attached evidence.
- Connector: C38 (see Appendix registry).
- Actions:
  1. Assemble Decision Manifest, DESIGN.md, Build Decision Set, Gate Report and source-of-truth links.
  2. Attach verification gates to each deliverable; record delivered / pending / blocked per item.
  3. Publish the preview by the available path (local file + browser; artifact-serving gap [G]) and note the limitation.
  4. Emit the Ship Package: deliverables, evidence ledger, preview link, sign-off checklist, carry-forward gaps (Figma MCP unconnected, token-spec tool absent).
- Entry gate: verdict PASS with evidence; a blocked or unverified gate cannot ship.
- Exit gate: every deliverable has tracked evidence status; preview link valid; sign-off complete; all carry-forward gaps listed.
- Failure mode: shipping on unverified evidence or silently dropping a gap. Hold the ship on any blocked deliverable; never claim a gap closed without a tool or evidence change.
- Handoff → end: the Ship Package (terminal artifact; no seventh phase).

## God-tier quality bar

Executed only in GATE. Eight measurable gates, each named once. Pass only if all eight are measured PASS with evidence; UNVERIFIED blocks PASS. Report the composite beside the binding constraint, never as a vanity number.

| Gate | Dimension | Canonical capability | Measurable bar |
|---|---|---|---|
| Q1 | Accessibility | C32 gate | 0 critical / 0 serious violations with stable rule IDs + evidence; keyboard-only pass; focus ≥3:1 contrast and ≥2 CSS px perimeter; targets ≥24×24 px (2.5.8); reflow clean at 320 px; no colour-only signalling; landmarks, H1→H2→H3 order, no-JS fallback. |
| Q2 | Performance | C21 gate | INP (not FID) p75 ≤ 200 ms; LCP ≤ 2.5 s; CLS ≤ 0.1; 0 long tasks > 50 ms on critical path; budget vetoes ≥1 proposed feature. |
| Q3 | Visual polish | C29 gate | 0 unresolved polish findings; 100% of visual values trace to DESIGN.md tokens (0 magic numbers); type scale, spacing rhythm, edge alignment conform; no generic placeholder imagery. |
| Q4 | No-generic-slop | C2 gate | 0 slop tells from the detector; every surface traces to the recorded direction; no default AI styling; anti-generic stance present at DESIGN and GATE. |
| Q5 | Motion craft | C15 gate | 100% of interactive states have timing/easing recorded in DESIGN.md; reduced-motion fallback verified; 0 unmotivated motion; micro-interactions ≤ 300 ms or documented exception. |
| Q6 | Award-bar score | C31 gate | Composite ≥ 8.0/10 on published CSSDA/Awwwards axes, no axis < 6.0; binding constraint named; tradeoffs recorded; score is a decision artifact, not a vendor claim. |
| Q7 | Creative-web GPU & shader integrity | C47 gate | 100% of GPU/paint/worklet features have a recorded capability check (C56), identical in preview and ship; verified WebGL2/Canvas 2D fallback at every target viewport for each GPU-dependent surface (C41, C52, C53); zero `glslangValidator` or bundler `check` errors with GPU property tests passing for every library block used (C44); beauty + debug PNG pair per shader stage and zero blank canvases; renderer/version set matches locked pins (three r186.1 or r187, R3F 9.8.2, never v10 alpha as stable); payload delta vs the no-WebGL baseline reported. Any blank canvas, missing fallback, compile error or unpinned renderer is a BLOCK. |
| Q8 | Motion & interaction fidelity | C59 gate | 100% of interactive states carry timing/easing and a verified reduced-motion fallback in the DESIGN.md motion-intent table; zero long tasks > 50 ms on the critical path during scrub/pin/smooth-scroll and zero non-compositor property animations in a scrub (C58, C64); compositor-only transform/opacity verified for every animated element; every animation > 5 s has a visible pause/stop/hide control; zero unsynced scroll triggers where smooth scroll is active (C62); award-rubric score computed at DECIDE with no axis < 6.0 and the binding constraint recorded. Layout-thrash scrub, missing pause control or unsynced trigger = REVISE; critical-path long task = BLOCK. |

Q7 and Q8 execute only in GATE; UNVERIFIED blocks PASS exactly as for Q1–Q6. Q7 measures GPU/shader integrity and Q8 measures motion sync/compositor behavior; neither overlaps Q1 a11y, Q2 CWV, Q5 intent-record or Q6 award-score metrics.

## Reduced-motion and WCAG 2.2 constraints (v2)

These constraints bind every v2 GPU, shader and motion surface. They reference existing rules by ID and add no new rule text.

- Interactive canvas/WebGL surfaces keep a semantic DOM underlayer with keyboard order, labels, focus ring and AA contrast; decorative canvases are `aria-hidden` when the DOM already carries the content (R1, R2, R7, Q1).
- A GPU surface is never the only input path: hit-testing, tooltips and controls are DOM elements with ≥24×24 px targets and non-colour state cues (R2, Q1).
- `prefers-reduced-motion: reduce` is resolved at DESIGN and again at BUILD (C56); every animated state gets an instant/static fallback, and the fallback behavior is observed in GATE (Q5, Q8).
- Auto-playing or scroll-driven motion longer than 5 s exposes a visible pause/stop/hide control; no flash, parallax or shader pulse fires under reduced motion (Q8, WCAG 2.2.2).
- Scrub and pin sequences animate transform/opacity only; layout properties and scroll-listener-driven positions are rejected (C58, C64, Q8).
- Contrast is checked on rendered frames, including shader gradients and canvas text, not only on DESIGN.md tokens (Q1, Q3).
- 320 px reflow, 200% zoom and no-JS paths are re-tested on the fallback surface, not only the GPU path (R7, Q1, C41, C52).

## Canonical capability rules

One authoritative copy of each rule; reference by C number elsewhere.

1. C1 — Pick an explicit aesthetic direction before writing UI; reject generic AI styling.
2. C2 — Detect and delete AI-slop tells; hold one explicit anti-generic taste bar at every stage.
3. C3 — Discover user needs with interviews, personas, journeys and usability tests before designing. [G: no craft skill installed; nearest path is business validation]
4. C4 — Scope the design problem, compose the specialist lanes, and emit one executor-neutral handoff.
5. C5 — Author and maintain a single DESIGN.md token/component contract that code must obey.
6. C6 — Author, lint, diff and export a formal token spec with WCAG contrast checks and DTCG/Tailwind output. [G: token-spec tool absent]
7. C7 — Extract existing tokens, components and patterns from the codebase before redesigning it.
8. C8 — Search a curated catalog of real systems, styles, palettes, font pairings and UX guidelines before inventing values.
9. C9 — Apply a professional font/color preset consistently to pages, docs and reports.
10. C10 — Design one consistent SVG icon set from an `icons.yaml` DNA and use real photos/icons, never generic placeholders.
11. C11 — Generate layout/style-faithful infographic and image prompt cards with data preserved and secrets stripped.
12. C12 — Produce self-contained dark-themed SVG/HTML infra and cloud diagrams with semantic color mapping.
13. C13 — Use a general-purpose diagram idiom for non-infra subjects instead of forcing the dark tech aesthetic. [G: concept-diagram tools absent]
14. C14 — Author generative art, data viz, shaders and programmatic video with headless export.
15. C15 — Apply motion, micro-detail and craftsmanship principles to every interactive state.
16. C16 — Write and validate a standalone timing/easing motion spec for handoff. [G: no motion-spec skill]
17. C17 — Design posters and static visual art directly in canvas-based environments.
18. C18 — Build from-scratch HTML landing pages, prototypes, decks and component labs surface-first with variants.
19. C19 — Serve and preview the built artifact through a shareable tunnel before sign-off. [G: local file + browser only]
20. C20 — Consult current platform docs before writing HTML/CSS/client-side JS.
21. C21 — Apply prioritized React/Next performance rules with before/after code and honor the perf budget.
22. C22 — Apply mobile-first iOS/Android and RN/Expo rules for layout, animation, images and state.
23. C23 — Scale components with compound APIs and state lifting; reject boolean-prop proliferation.
24. C24 — Source registry components via CLI and customize them into the project's token system.
25. C25 — Build, version and govern a Storybook-style component library with token ownership. [G: no authoring skill]
26. C26 — Plan preview-first, behavior-locked refactors in impact order, gated on characterization tests.
27. C27 — Audit UI code against interface guidelines and emit exact `file:line` findings.
28. C28 — Deliver specific, ranked, actionable critique against HIG and design principles.
29. C29 — Tighten spacing, sharpen type and clean edges in a dedicated final refinement pass.
30. C30 — Run observed-only rendered QA across viewport/state captures and return a score with PASS/REVISE/BLOCK.
31. C31 — Score the surface on published CSSDA/Awwwards axes, name the binding constraint and record tradeoffs.
32. C32 — Gate keyboard, focus, screen reader, target size, contrast and reflow with stable rule IDs and evidence.
33. C33 — Implement a11y fixes in code against the audit's rule IDs. [G: no dedicated skill; route to the design-system authoring lane]
34. C34 — Check locale terminology, cultural fit, placeholders/plurals/format and rendered CJK quality.
35. C35 — Convert a supplied screenshot into structured tokens and components. [G: no screenshot-to-code skill]
36. C36 — Read Figma frames into DESIGN.md tokens and components. [G: Figma MCP not connected; intended path is the design-system authoring lane]
37. C37 — Design, review and improve native and Apple-inspired web/marketing surfaces against Apple HIG.
38. C38 — Emit executor-neutral handoffs with verification gates and deliverable/evidence tracking.
39. C39 — Generate deck, PDF, spreadsheet and document deliverables with export handoffs.
40. C40 — Plan in-app onboarding, activation journeys and growth experiments.

### Creative-web capabilities C41–C64 (v2 merge)

One authoritative line each; every other v2 section references these IDs only. Phase tags mirror the phase map.

41. C41 — Default to WebGPU where the visual needs it but keep a WebGL2 fallback; use `WebGPURenderer` from `three/webgpu` with `await renderer.init()`, and keep raw-GLSL `ShaderMaterial`/`onBeforeCompile` work on `@react-three/fiber/legacy`. [BUILD] [E]
42. C42 — Author custom materials as a TSL node graph (`colorNode`/`positionNode`/`outputNode` from `three/tsl`) rather than GLSL strings whenever the target renderer is WebGPU, emitting WGSL or GLSL ES 3.00 through the `NodeBuilder` pair. [DESIGN/BUILD] [E]
43. C43 — Port GLSL into TSL as `Fn` nodes instead of pasting strings into a node material, because `glslFn` compiles only on WebGL2 and `wgslFn` only on WebGPU, and a GLSL material on a WebGPU canvas renders blank with `onBeforeCompile` never called. [BUILD] [E]
44. C44 — Wire the shader tooling chain (`glslangValidator` plus the bundler/checker) before any GPU code is written, inlining only the library functions a shader uses and linting for WebGL1, sine-hash and missing `mainImage` faults. [BUILD] [E]
45. C45 — Choose the entry import by renderer (`three/webgpu` → async `WebGPURenderer`, `three` → sync `WebGLRenderer`), passing R3F renderer settings through `renderer={{ ... }}`/`gl={{ ... }}` and reserving `/legacy` for WebGL-only libraries. [BUILD] [E]
46. C46 — Use the WebGPU render pipeline for effects (`RenderPipeline`, renamed from `PostProcessing` in r182, with TSL `pass()`/`bloom()`/`tonemap()` nodes and `renderer.compute()`) instead of the WebGL `EffectComposer`; depth-only render targets are supported. [BUILD] [E]
47. C47 — Verify shader output with inspectable stages (per-stage debug mode plus a beauty and a debug PNG), a bundler `check` that lints and compiles with `glslangValidator`, and GPU property tests for the library blocks used — never by eyeballing. [GATE] [E]
48. C48 — Scope the effect before committing: justify per-pixel work, a real 3D scene or thousands of independent elements before reaching for shaders, and design a semantic progressively-enhanced DOM life for every heavy surface. [DECIDE] [E]
49. C49 — Measure before optimizing shaders: profile draw calls, fill rate, shader stalls and per-frame CPU work, apply instancing/batching/LOD, cut critical-path long tasks, and take the compute path only for genuine parallel work. [BUILD/GATE] [E]
50. C50 — Gate on the foundation skills and a pinned stable renderer line (r186/lts with `WebGLRenderer` for marketing sites), reserving WebGPU+TSL for effects that need it and pinning the whole version set so every example compiles with no removed API. [DECIDE/BUILD] [E]
51. C51 — Deploy Canvas 2D as the default universal 2D drawing surface (CPU-bound, no shaders) for the chart/icon/text layer, and upgrade only the heavy compute to a GPU path. [DESIGN/BUILD] [E]
52. C52 — Route compute-heavy work (particles, physics, 1M+ data points, image filters) to WebGPU only when `navigator.gpu` is present, falling back to WebGL2 then Canvas 2D when it is absent. [BUILD] [E]
53. C53 — Register CSS Paint worklets (`registerPaint`) for backgrounds/borders/masks only behind `@supports (background: paint(id))`, and emit a static fallback for non-Chromium consumers. [DESIGN/BUILD] [E]
54. C54 — Escalate SVG animation along the fixed ladder CSS → WAAPI → GSAP → SMIL, using SMIL only for self-contained SVG files loaded through `<img>`, and record timing/easing for every interactive state. [DESIGN/BUILD] [E]
55. C55 — Select Lottie/dotLottie for timeline/decorative animation and Rive for interactive/stateful motion, injecting only the chosen runtime and never the authoring toolchain as the surface. [DESIGN] [E]
56. C56 — Feature-detect every GPU, paint and worklet claim at runtime and record the detection result in BUILD so the preview and the ship artifact agree. [BUILD] [E]
57. C57 — Register the full GSAP plugin set once (`ScrollTrigger`, `ScrollSmoother`, `Flip`, `SplitText`, `MorphSVG`, `DrawSVG`, `Observer`, `Draggable`) before any `scrollTrigger` option is used. [BUILD] [E]
58. C58 — Drive scroll-linked scenes with one `scrollTrigger` per tween/timeline (or one wrapping timeline) using `scrub`/`pin`/`snap`/`toggleActions` rather than scroll listeners, and keep all scrubbed properties on transform and opacity. [BUILD] [E]
59. C59 — FLIP every layout change by capturing `Flip.getState()` before the DOM mutation and calling `Flip.from(state, { duration, ease, stagger })` after it (or the native capture-rect → invert-transform → animate-to-zero equivalent), using `absolute: true` for flex/grid reflow. [BUILD/GATE] [E]
60. C60 — Use physics-spring feel for interactive feedback (Motion `stiffness: 300–500`, `damping: 30`, `mass: 1`, or GSAP `physics2DPlugin`/`InertiaPlugin`) and never linear `+=` tweens. [DESIGN/BUILD] [E]
61. C61 — Use `SplitText`, `MorphSVG` and `DrawSVG` for per-character reveals, shape morphing and line drawing only where they earn a slot, honoring 3.15 deprecations (`yoyoEase` → `easeReverse`). [DESIGN/BUILD] [E]
62. C62 — Synchronize the scroll container (`ScrollSmoother`/`Lenis` with `ScrollTrigger.update`) before any pin or scrub, since unsynced scroll is the top reported GSAP scroll-failure cause. [BUILD] [E]
63. C63 — Prefer platform motion for cross-view and scroll-timeline effects (`@view-transition { navigation: auto }` plus matching `view-transition-name`, and `animation-timeline: scroll()/view()` with `view-timeline-name`) before reaching for a library. [DESIGN/BUILD] [E]
64. C64 — Prefer the native Web Animations API for frame-to-frame motion outside scroll (Motion One's WAAPI core, or `motion/mini` for framework-agnostic use) and animate only transform/opacity for compositor safety. [BUILD] [E]

## Creative-web decision: native CSS vs GPU libraries (v2)

Escalation is workload-shaped, never an aesthetic default. Decide per surface at DECIDE, record the choice in the Decision Manifest, and re-check at BUILD when capability detection changes (C56).

| Surface need | Start here | Escalate when | Rules (reference only) |
|---|---|---|---|
| Layout, states, hover/focus, reflow | Native CSS + headless primitives | never for visual state; library only for focus/keyboard/ARIA | D3, R7 |
| 2D charts, icons, text overlays | Canvas 2D | compute-bound filter or 1M+ points → WebGPU, then WebGL2, then Canvas 2D | C51, C52 |
| Self-contained decorative SVG | CSS keyframes → WAAPI | timeline control → GSAP; standalone `<img>` file → SMIL | C54, C64 |
| Cross-view / scroll-linked narrative | View Transitions + `animation-timeline` | only where the platform API is unsupported at target and a fallback is designed | C63, D3 |
| Scroll-scrub, pin, FLIP layout change | native scroll timeline first | GSAP ScrollTrigger/Smoother/Flip when scrub, pin or snap is required | C58, C59, C62 |
| Per-character, shape-morph, line-draw effects | static SVG/text | GSAP SplitText/MorphSVG/DrawSVG only where the effect carries meaning | C61 |
| Custom material / shader-grade surface | token/CSS surface, no shader | justified per-pixel 3D or thousands of independent elements, with a designed DOM life | C42, C43, C44, C46, C48 |
| Heavy parallel compute | CPU/Canvas 2D | genuine parallel work only, with the locked renderer line and a `navigator.gpu` check | C46, C49, C50, C52 |

Three.js/WebGL/shaders are justified only for a real 3D scene, per-pixel effects CSS cannot express, or thousands of independent elements; otherwise the native surface wins (C48, Q7). GSAP is justified for scrub/pin/snap, FLIP state capture or plugin-specific text/SVG morphing; platform motion wins for simple cross-view and scroll effects (C58, C59, C61, C63, C64). Any escalation carries a tested fallback and a reported payload delta (Q2, Q7).

## Award rules

One authoritative copy; reference by R number elsewhere. OFFICIAL = standard/spec/government; PRACTITIONER = consultancy heuristic; CONTESTED = disputed, never settled.

1. R1 [OFFICIAL] Target WCAG 2.2 Level AA as the only stable baseline; treat 2.1 and earlier as superseded; extend to native via WCAG2ICT.
2. R2 [OFFICIAL] Implement all nine WCAG 2.2 additions: 2.4.11, 2.4.12, 2.4.13, 2.5.7, 2.5.8, 3.2.6, 3.3.7, 3.3.8, 3.3.9. Keep focus visible; focus ≥3:1 and 2 CSS px perimeter; non-drag alternative; cognitive-test-free login; no forced re-entry.
3. R3 [OFFICIAL/CONTESTED] Never claim WCAG 3.0 conformance — draft WD 2026-09-10; no WCAG 2.3 planned; "WCAG 3 alignment" is premature marketing.
4. R4 [OFFICIAL] Use WCAG-EM 2.0 for structured evaluation, labelled draft (First Draft Note 2026-02-05).
5. R5 [OFFICIAL] Design cognitive accessibility as an explicit workstream; flag draft research notes.
6. R6 [OFFICIAL/CONTESTED] Adopt DTCG 2025.10 as stable vendor-neutral token exchange; explicitly NOT a W3C Standard or Recommendation.
7. R7 [OFFICIAL] Build a11y at source: semantic HTML first, progressive enhancement, no-JS fallback, landmarks, H1→H2→H3 order, labels, meaningful alt text.
8. R8 [OFFICIAL/CONTESTED] Reuse certified components pinned to a WCAG version stable ≥1 year; accessible components alone do not make a service accessible.
9. R9 [PRACTITIONER] Four guidance tiers: principles, heuristics, patterns, charters. Make principles memorable and general-but-actionable.
10. R10 [PRACTITIONER] Design for neuroinclusion: simplicity, clarity, control, support, co-creation; high contrast, no colour-only signalling.
11. R11 [PRACTITIONER/CONTESTED] ~5 representative users, realistic tasks, iterate test-fix-test; "75% average metric gains" is unattributed — never cite it.
12. R12 [PRACTITIONER] Treat AI agents as users: vision-based, DOM/accessibility-tree and API interaction; better semantics serve humans and agents alike.
13. R13 [PRACTITIONER] Scope genAI narrowly, lead with user value, no "Powered by AI", no default chat.
14. R14 [PRACTITIONER] Hybrid prompt+GUI and specific contextual suggestions; output still concise, scannable, inverted-pyramid plain writing.
15. R15 [PRACTITIONER] Chatbots: state capabilities and limits, signal what they see, offer suggestions, enable handoff, never rely on a sparkles icon alone.
16. R16 [PRACTITIONER] Guard user autonomy in agentic flows; confirm irreversible acts; keep discovery and evaluation; handle personal data carefully.
17. R17 [OFFICIAL/CONTESTED] Instrument INP, not FID (obsolete since March 2024); budgets veto features; pre-2024 FID guidance is stale.
18. R18 [PRACTITIONER/CONTESTED] Vendor trend figures are self-reported; directional only.
19. R19 [PRACTITIONER/CONTESTED] Figma 2026 trend list is an aesthetic menu, not usability evidence; gate each trend against R1.
20. R20 [PRACTITIONER/CONTESTED] Adobe 2026 trends inform brand/aesthetic direction only, never accessibility or usability standards.
21. R21 [PRACTITIONER/CONTESTED] Container queries, atomic decomposition and three-layer tokens with a11y built into components; "WCAG 2.1 AA baseline" is stale.

Contested summary [G/CONTESTED]: WCAG 3 conformance; DTCG as a W3C Standard; "75% average metric gains"; Figma/Adobe percentages and forecasts; FID; WCAG 2.1 baseline; "accessible components make a service accessible".

## Pinned toolchain

Point-in-time pins observed 2026-11-27 (npm `latest` unless noted). One authoritative copy; reference by pin or D number elsewhere.

| Tool | Pin | Basis |
|---|---|---|
| shadcn CLI (`shadcn`) | 4.23.1 | npm latest; tag shadcn@4.23.1 (2026-11-25) |
| Tailwind CSS | 4.3.5 (v3 LTS 3.4.19) | npm latest; tag v4.3.5 |
| React / react-dom | 19.3.1 | npm latest; tag v19.3.1; no React 20 stable |
| Next.js | 16.4.6 | npm latest; preview 16.5.0-preview.0 |
| Vite | 8.4.0 | npm latest; tag v8.4.0 |
| TypeScript | 7.0.2 | npm latest on 2026-11-27 |
| React Router | 8.5.3 | npm latest; tag react-router@8.5.3 |
| Astro | 7.4.13 (@astrojs/react 7.1.9) | npm latest values |
| Radix (representative primitive) | 1.3.1 | @radix-ui/react-dialog latest |
| MUI (@mui/material) | 9.6.0 | npm latest; tag v9.6.0 |
| Ant Design (antd) | 6.7.2 | npm latest; tag 6.7.2 |
| Chakra UI (@chakra-ui/react) | 3.38.0 | npm latest |
| Headless UI (@headlessui/react) | 2.2.10 | npm latest |
| GitHub Primer React | 38.47.0 | npm latest; tag @primer/react@38.47.0 |

1. D1 [E/I] Default to Radix 1.3.1 for shadcn work (broadest style coverage); choose Base UI only on greenfield shadcn v4 via `--base base-ui`; React Aria for behavior-only primitives outside the registry. No repo-wide Radix version [G: releases/latest 404].
2. D2 [E/I] Pick v0 for this Next/Tailwind/shadcn stack or repo-native iteration; Figma Make when authored frames + MCP ingest are the source of truth; Lovable when backend/auth scaffolding outranks stack fidelity. Lovable TanStack default is vendor-secondary [G].
3. D3 [E/I] Native CSS for layout and state (container queries, `:has()`, View Transitions) with fallbacks; headless library only for focus/keyboard/ARIA behavior CSS cannot express. Size container queries and `:has()` are Widely available; style queries, anchor positioning and same-document View Transitions are Newly available.
4. D4 [E/I] Next for RSC/server-rendered apps; Vite + React Router for SPAs; Astro for content-first sites needing shadcn. Next 16.4.6 makes Cache Components default.
5. D5 [E/I] shadcn is CLI + registry, not a versioned component package; 4.23.1 pins the CLI only. Audit registry components separately; never report "shadcn/ui component library 4.23.1".
6. D6 [E/I] MUI/Ant/Chakra for opinionated product UI; Primer React as an accessibility/token reference, not a drop-in kit; headless primitives for a bespoke visual system.
7. D7 [E/I] Pin React 19.3.1, do not plan around React 20; before adopting TypeScript 7.0.2 verify each UI library's declared peer range.

Carry-forward gaps [G]: Radix repo-wide tag 404; Astro license MIT (npm) vs NOASSERTION (GitHub); design-to-code vendors publish no semver (pins are doc dates); version pins are point-in-time — re-check TypeScript 7.x peers and integration tags before re-pinning. Baseline is an editorial classification, not a version.

### Creative-web version pins (v2, 2026-11-27)

Dated point-in-time pins; each row carries its own source. Spec-state rows are contested and never binding. Re-check TypeScript 7.x peers, Next integration tags and the browser/OS ladder before re-pinning.

| Component | Pin | Date / status | Source URL |
|---|---|---|---|
| three.js | r187.0 / `three@0.187.0` | latest, 2026-10-30 | https://www.utsubo.com/blog/threejs-2026-what-changed |
| three.js stable target | r186.1 | patch 2026-09-24; r186 base 2026-09-08 | https://www.skills.sh/emiliodominguez/threejs-skills/threejs-shaders |
| three.js r185 | r185 | 2026-06-25 (WebXR on WebGPU, clustered lighting) | https://threejs.org/docs |
| @react-three/fiber | 9.8.2 stable; v10.0.0-alpha.6 (opened 2026-10-11) | current 2026-11-27 | https://github.com/pmndrs/react-three-fiber/releases |
| @react-three/drei | 10.7.9 | observed 2026-11-27 | https://agentgid.com/skills/cloudai-x/threejs-skills/ |
| @react-three/tsl | alpha (v10) | observed 2026-11-27 | https://r3f.docs.pmnd.rs/next/webgpu/overview |
| R3F v10 peer range | three >=0.185.0; React >=19.0 <19.4 | migration doc 2026-11-27 | https://r3f.docs.pmnd.rs/next/migration/v10 |
| TSL | r187 | guide version 2026-11-27 | https://threejs.org/tsl |
| WebGPU (browser engine status) | Chrome/Edge 113+, Firefox 141+ (Windows), Safari 26+ | W3C CR draft 2026-09-15; status 2026-10-02 | https://caniuse.com/webgpu |
| WebGPU implementation matrix | Dawn / wgpu / WebKit engines | status 2026-10-02 | https://github.com/gpuweb/gpuweb/wiki/Implementation-Status |
| glslangValidator | latest via `brew install glslang` / `apt install glslang-tools` | observed 2026-11-27 | https://github.com/gokayfem/shader-skills |
| p5.js | 2.4.0 | published 2026-11-12 | https://github.com/processing/p5.js/releases/tag/v2.4.0 |
| p5.js WebGPU renderer | 2.2.x (experimental) | 2026; Editor default 2026-07 | https://processingfoundation.org/blog/p5js-21-and-22-expanding-graphics-avenues-with-p5strands-improvements-and-webgpu/ |
| p5.js shader/workflow | 2.3.0 | 2026-06 | https://processingfoundation.org/blog/whats-new-in-p5js-230/ |
| WebGPU spec | Candidate Recommendation Draft | 2026-01-29 | https://www.w3.org/TR/2026/CRD-webgpu-20260129/ |
| WGSL spec | Candidate Recommendation Draft | 2026-11-26 | https://www.w3.org/TR/WGSL/ |
| WebGPU baseline tier | Chrome/Edge 113, Safari 26.0, Firefox 141/145 | 2026-01 baseline | https://www.utsubo.com/blog/frontier-web-apis-2026-production-ready |
| CSS @property / Properties & Values API | production-ready | observed 2026-11-27 | https://www.mironsoft.de/en/blog/css-houdini-paint-and-layout-api-guide |
| CSS Painting API spec | Editor's Draft | 2026-11-27 | https://drafts.css-houdini.org/css-paint-api/ |
| CSS Painting API support | Limited availability (not Baseline) | MDN observed 2026-11-27 | https://developer.mozilla.org/en-US/docs/Web/API/CSS_Painting_API |
| SVG animation ladder | CSS / WAAPI / GSAP / SMIL | observed 2026-11-27 | https://svg.dog/learn/how-to-animate-svg/ |
| SVG animation comparison | four methods, transform/opacity S-tier | observed 2026-11-27 | https://motion.dev/docs/svg-animation |
| SVG path animation | `offset-path`/`offset-distance` | 2026-05 | https://cssvg.com/blog/svg-path-animation |
| GSAP core | 3.15.1 | npm latest, published 2026-11-04 | https://registry.npmjs.org/gsap/3.15.1 |
| GSAP 3.15.0 release | 3.15.0 | 2026-04-13 | https://github.com/greensock/GSAP/releases/tag/3.15.0 |
| GSAP free toolset | 3.13 | 2025-04-29 | https://gsap.com/blog/3-13/ |
| motion (Framer Motion) | 14.14.0 | npm latest, 2026-11-21 | https://registry.npmjs.org/motion/latest |
| framer-motion (legacy alias) | 11.13.1 | npm, 2026-11-21 | https://registry.npmjs.org/framer-motion/11.13.1 |
| Motion One (merged) | 11.11.12 | merged 2025; observed 2026-11-27 | https://whichtool.fyi/compare/framer-motion-vs-motion-one |
| View Transitions, same-document | Chrome/Edge 111+, Safari 18, Firefox 144+ | observed 2026-11-27 | https://caniuse.com/cross-document-view-transitions |
| View Transitions, cross-document MPA | Chrome/Edge 126+, Safari 18.2+ | observed 2026-11-27 | https://developer.chrome.com/docs/web-platform/view-transitions |
| CSS scroll-driven animations | Baseline Newly available; Chrome/Edge 115+, Safari 26+, Firefox 159+ | 2026-10-27 | https://web-platform-dx.github.io/web-features-explorer/features/scroll-driven-animations/ |
| WCAG reduced-motion techniques | C39 / SCR40, WCAG 2.2.2 | observed 2026-11-27 | https://www.w3.org/WAI/WCAG22/Techniques/css/C39 |
| Awwwards evaluation weights | Design 40 / Usability 30 / Creativity 20 / Content 10 | observed 2026-11-27 | https://www.awwwards.com/about-evaluation/ |
| CSSDA WOTD bar | ≥8.0; UI 40 / UX 30 / Innovation 30 | observed 2026-11-27 | https://www.cssdesignawards.com/about |

## Canonical skill registry

One row per source skill id — every id mapped exactly once. Phase = flow phase(s) served; rule = canonical capability / quality gate. Commands are documented-only (never executed): installable ids use the ecosystem form `npx skills add <id>`; host equivalent `hermes skills install <identifier>` is observed in local CLI help [E]. OMH-managed local ids arrive via `omh install --full` — no per-skill install flag exists [G].

| Source skill id | Phase | Rule | Documented install command (never executed) |
|---|---|---|---|
| anthropics/skills@frontend-design | DECIDE | C1, C2 | `npx skills add anthropics/skills@frontend-design` |
| anthropics/skills@theme-factory | DECIDE | C9 | `npx skills add anthropics/skills@theme-factory` |
| anthropics/skills@canvas-design | DESIGN | C17 | `npx skills add anthropics/skills@canvas-design` |
| anthropics/skills@web-artifacts-builder | DESIGN | C18 | `npx skills add anthropics/skills@web-artifacts-builder` |
| leonxlnx/taste-skill@design-taste-frontend | DECIDE / DESIGN / GATE | C1, C10, C29, C30 | `npx skills add leonxlnx/taste-skill@design-taste-frontend` |
| leonxlnx/taste-skill@high-end-visual-design | DECIDE | C1 | `npx skills add leonxlnx/taste-skill@high-end-visual-design` |
| nextlevelbuilder/ui-ux-pro-max-skill@ui-ux-pro-max | DECIDE | C1, C8 | `npx skills add nextlevelbuilder/ui-ux-pro-max-skill@ui-ux-pro-max` |
| pbakaus/impeccable@impeccable | DECIDE / GATE | C2, C28 | `npx skills add pbakaus/impeccable@impeccable` |
| pbakaus/impeccable@critique | GATE | C28 | `npx skills add pbakaus/impeccable@critique` |
| pbakaus/impeccable@polish | GATE | C29, Q3 | `npx skills add pbakaus/impeccable@polish` |
| wshobson/agents@tailwind-design-system | DESIGN | C5 | `npx skills add wshobson/agents@tailwind-design-system` |
| arvindrk/extract-design-system@extract-design-system | DESIGN | C7 | `npx skills add arvindrk/extract-design-system@extract-design-system` |
| uizze/uizze@uizze-ui | DESIGN | C10 | `npx skills add uizze/uizze@uizze-ui` |
| vercel-labs/agent-skills@vercel-react-best-practices | BUILD / GATE | C21, Q2 | `npx skills add vercel-labs/agent-skills@vercel-react-best-practices` |
| vercel-labs/agent-skills@vercel-react-native-skills | BUILD | C22 | `npx skills add vercel-labs/agent-skills@vercel-react-native-skills` |
| vercel-labs/agent-skills@vercel-composition-patterns | BUILD | C23 | `npx skills add vercel-labs/agent-skills@vercel-composition-patterns` |
| vercel-labs/agent-skills@web-design-guidelines | GATE | C27, C32 | `npx skills add vercel-labs/agent-skills@web-design-guidelines` |
| sleekdotdesign/agent-skills@sleek-design-mobile-apps | BUILD | C22 | `npx skills add sleekdotdesign/agent-skills@sleek-design-mobile-apps` |
| shadcn-ui/ui@shadcn | BUILD | C24, D5 | `npx skills add shadcn-ui/ui@shadcn` |
| emilkowalski/skill@emil-design-eng | DESIGN / GATE | C15, Q5 | `npx skills add emilkowalski/skill@emil-design-eng` |
| omh-frontend | DECIDE / DESIGN / BUILD / GATE / SHIP | C2, C4, C5, C7, C15, C21, C24, C32, C34, C38 | `omh install --full` |
| omh-design-quality-gate | GATE | C29 | `omh install --full` |
| omh-design-orchestration | DISCOVER / SHIP | C4, C38 | `omh install --full` |
| omh-apple-design | DECIDE / BUILD / GATE | C22, C28, C37 | `omh install --full` |
| omh-award-bar-score | GATE | C31, Q6 | `omh install --full` |
| omh-accessibility-audit | GATE | C32, Q1 | `omh install --full` |
| omh-visual-qa | GATE | C30 | `omh install --full` |
| omh-frontend-refactor | SHIP (maintain) | C26 | `omh install --full` |
| omh-image-cards | DESIGN | C11 | `omh install --full` |
| omh-localization-review | GATE | C34 | `omh install --full` |
| claude-design | DECIDE / DESIGN | C2, C4, C5, C15, C18 | `omh install --full` |
| popular-web-designs | DECIDE | C8, C9 | `omh install --full` |
| draw-icons | DESIGN | C10 | `omh install --full` |
| baoyu-infographic | DESIGN | C11 | `omh install --full` |
| architecture-diagram | DESIGN | C12 | `omh install --full` |
| p5js | DESIGN | C14 | `omh install --full` |
| modern-web-guidance | BUILD | C20 | `omh install --full` |
| ascii-video | DESIGN | C14 | `omh install --full` |
| manim-video | DESIGN | C14 | `omh install --full` |
| dogfood | GATE | C30 | `omh install --full` |
| omh-materials-package | SHIP | C39 | `omh install --full` |
| omh-lifecycle-growth | SHIP (operate) | C40 | `omh install --full` |
| omh-verification-gate | SHIP | C38 | `omh install --full` |
| omh-product-discovery-validation | DISCOVER | C3 nearest path [G] | `omh install --full` |

Coverage: 20 installable + 22 local catalog ids + 2 gap-adjacent ids (`omh-verification-gate`, `omh-product-discovery-validation`) = 44 rows, no duplicates. Named capability gaps with no installable id [G]: C3 UX research, C6 token-spec tool, C13 concept diagrams, C16 motion spec, C19 artifact serving, C25 component-library authoring, C33 a11y remediation, C35 screenshot-to-code, C36 Figma-frame-to-code. No command above was executed.

### Creative-web registry additions (v2)

Eleven new source ids, none present in the 44-row table above; 55 rows total, no duplicate ids. Counts are self-reported [C] and directional only, never ship-time claims. Install commands are documented-only (never executed).

| Source skill id | Phase | Rule | Reported count (direction only) | Documented install command | Source URL |
|---|---|---|---|---|---|
| cloudai-x/threejs-skills/threejs-shaders | BUILD / GATE | C41–C50 | 24.5K (22.7K–25.7K across aggregators) [C] | `npx skills add cloudai-x/threejs-skills --skill threejs-shaders` | https://www.skills.sh/cloudai-x/threejs-skills/threejs-shaders |
| emiliodominguez/threejs-skills/threejs-shaders | BUILD | C41, C50 | 34 | `npx skills add emiliodominguez/threejs-skills --skill threejs-shaders` | https://www.skills.sh/emiliodominguez/threejs-skills/threejs-shaders |
| gokayfem/shader-skills/shader-art-coding | BUILD / GATE | C44, C47 | 188 | `npx skills add gokayfem/shader-skills --skill shader-art-coding` | https://www.skills.sh/gokayfem/shader-skills/shader-art-coding |
| iart-ai/webgl-animation-skills/shader-glsl | DESIGN / BUILD | C14, C52 | 2.7K | `npx skills add iart-ai/webgl-animation-skills --skill shader-glsl` | https://www.skills.sh/iart-ai/webgl-animation-skills/shader-glsl |
| openmontageinc/openmontage/threejs-shaders | BUILD | C41, C42 | 1.8K | `npx skills add openmontageinc/openmontage --skill threejs-shaders` | https://www.skills.sh/openmontageinc/openmontage/threejs-shaders |
| keejkrej/threejs-skills/threejs-shaders | BUILD | C41, C43 | 4 | `npx skills add keejkrej/threejs-skills --skill threejs-shaders` | https://www.skills.sh/keejkrej/threejs-skills/threejs-shaders |
| adamperlis/awwwards-motion/motion | GATE | C31, C63 | 1 | `npx skills add adamperlis/awwwards-motion --skill motion` | https://www.skills.sh/adamperlis/awwwards-motion/motion |
| emmraan/agent-skills/creative-webgl-shaders | DECIDE / BUILD | C48 | 5 (15 on creator page) [C] | `npx skills add emmraan/agent-skills --skill creative-webgl-shaders` | https://www.skills.sh/emmraan/agent-skills/creative-webgl-shaders |
| iart-ai/web-animation-skills | BUILD / GATE | C57, C58, C59 | 9 skills; 12.1K total installs | `npx skills add iart-ai/web-animation-skills` | https://github.com/iart-ai/web-animation-skills |
| LottieFiles/motion-design-skill | DESIGN | C55 | 3.7K stars (2.0K reported elsewhere) [C] | `npx skills add LottieFiles/motion-design-skill` | https://github.com/LottieFiles/motion-design-skill |
| delphi-ai/animate-skill | DESIGN / BUILD | C15, C64 | 179-line SKILL.md; count [G] | `npx skills add https://github.com/delphi-ai/animate-skill --skill animate` | https://github.com/delphi-ai/animate-skill |

Gap [G]: no listed skill targets WebGPU compute/GPGPU, WGSL verification or WebGPU `RenderPipeline` post-processing; no listed skill ships a WGSL verifier. The `cloudai-x/threejs-skills` umbrella (13 skills, 275.4K total installs) is documented at https://www.skills.sh/cloudai-x/threejs-skills and pins the r186 checks; `gokayfem/shader-skills` ships 186 GLSL functions across 20 modules at https://github.com/gokayfem/shader-skills.

## Contested claims excluded from binding decisions (v2)

Every item below is [C]. None enters C41–C64, the registry, the pins or a Q7/Q8 verdict. Operating law 5 and DECIDE action 5 govern them.

- three.js lane: install counts for `cloudai-x/threejs-skills/threejs-shaders` diverge across skills.sh/creator/aggregators (direction only); Safari WebGPU support conflicts between caniuse and gpuweb sources (secure-context + OS check required); "WebGPU production-ready" is a direction, not a guarantee; R3F v10.0.0-alpha.6 is alpha and never a stable pin; `PCFSoftShadowMap` removal in r186 is a migration, not a safe API; FID is obsolete (R17).
- Generative lane: WebGPU coverage and 15–30× compute gains are benchmark-dependent — never cite one multiplier; WebGPU v2 features are draft; "WebGPU is the default graphics layer" is migration-in-progress with WebGL2 as the floor; no universal Lottie-vs-Rive winner (dotLottie state machines are not native Rive equivalents); Awwwards and CSSDA rubrics are separate and never merged into one score (C31, Q6); "WebGL is dead" is false while WebGL2 remains the floor and SMIL is supported; runtime totals are directional; the W3C spec-state conflict (CRD 2026-01-29 vs a cited CR draft 2026-09-15 vs WGSL CRD 2026-11-26) is unresolved and not a binding pin.
- Motion lane: GSAP "100% free" is license-qualified since 3.13 — check the Standard License text; cross-document View Transitions are not shipped in Firefox as of 2026-11-27; scroll-driven animation global support is below universal and needs a fallback; Motion `layout`/`layoutId` superiority is blog opinion (A/B build, not fact); Motion One vs Framer Motion is a category error since the 2025 merge; scroll animation is not a performance guarantee — compositor-only applies to transform/opacity; 2026 award/trend statistics are self-reported (R18–R21).
- Gap [G]: re-verify counts at skills.sh before any ship-time claim; the pin set must be re-pulled before republishing.
## Merge dedup ledger (v2)

Already covered by C1–C40/R1–R21 and deliberately not re-issued: generative no-slop + no-JS fallback (C14/C2/R7/Operating law 1), pre-build scoring (C31/Q6), generic reduced-motion gating (R1/R2/R4/C15/Q5), performance-budget binding (Q2/R17/C21), WCAG 2.2 AA additions (R1/R2/Q1), and the eight pre-existing generative/motion skill ids already in the registry.

Retained once with narrow scope: C48/C49/C50 (cost, GPU metrics, renderer pins), C52/C54/C56 (feature detection, SVG ladder, BUILD record), C61/C64 (plugin specifics, WAAPI footprint). No C41–C64 rule text appears outside its home section; Q7 and Q8 introduce no metric overlap against Q1/Q2/Q5/Q6.
