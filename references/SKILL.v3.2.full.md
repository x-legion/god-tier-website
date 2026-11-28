---
name: god-tier-website
description: "Use when building award-tier websites. One six-phase flow."
license: MIT
metadata:
  tags: [website, ui, ux, frontend, design-system, accessibility, wcag, award-tier]
  retrieval_date: "2026-11-27"
  evidence_key: E=observed I=inference G=gap
  version: "3.2"
---

# God-tier website system

One spine, six phases: DISCOVER → DECIDE → DESIGN → BUILD → GATE → SHIP. Each phase owns one canonical capability and emits one named artifact that is the next phase's entry gate. No capability is used twice; no boilerplate is emitted.

Retrieval date: 2026-11-27. Evidence marks: [E] observed on that date; [I] inference from observed facts; [G] absent or unverified. Every pin, rule and claim below is [E] unless marked otherwise. Install commands in the Appendix are documented-only: record them, never execute them.

Revision 3 (2026-11-28): folds impeccable, design-taste-frontend and modern-web-guidance into C65–C95, one new gate Q9 and the v3 evidence appendix. Every v2 rule (C1–C64, R1–R21, D1–D7, Q1–Q8), phase, registry row and pin remains authoritative and unchanged; v3 additions are referenced by ID only outside their home sections.
Revision 4 (2026-11-28): merges the net-new animation capabilities as C96–C101 (C96–C100 [E], C101 [I]) with an ID-only Q8 bar extension; four registry rows were added and the iart-ai/web-animation-skills row extended in place, with no new gate, pin row or executed install command. Every earlier rule, gate, registry row and pin remains unchanged.
Revision 5 (2026-11-28): merges instalanding.ai as C102–C117 with ID-only phase maps, one registry row, two dated pins, a per-candidate gap ledger, a source-to-rule map and Q8/Q9 gate-bar extensions; no existing rule text rewritten, no install command executed.

## Operating law

1. Emit rules and decisions, never template code. Output is imperatives, gate definitions, connector assignments and named artifacts; code appears only as `file:line` findings. Applies to every phase and gate.
2. One capability per phase, one artifact per phase. A failure mode blocks the handoff rather than degrading it.
3. Dedup invariant: rule texts C1–C117, R1–R21, D1–D7 and Q1–Q9 each appear exactly once, in their home section. Everywhere else — phase maps, gate bars, decision table, constraints, registry, pins and contested ledger — reference them by ID only.
4. Source skill ids appear only in the Appendix registry; body text names capabilities by C/Q number.
5. Mark every unverified claim [G] and exclude it from binding decisions. Never assert a contested claim as settled.
6. Require an authorized problem statement; stop and ask if none exists. Never invent scope.

## Standing rules for this user

These rules apply to every build this user owns, unchanged, regardless of stack or phase:

1. Lean by default: measure and report local payload size on every deliverable; cap third-party assets at one font family; prefer a single low-CPU tab over parallel heavy processes (a plateau from ~10 ffmpeg instances is a real cost the user has observed). [user standing preference]
2. With/without parity: when asked to compare a method or skill, build the with-skill variant and the baseline variant from the same content, persona, and stack; a difference from different content is invalid. The comparison takes more than two variants when asked — baseline plus one build per method, each on the same content, persona and stack, with one measured column per variant.
3. No evidence, no PASS: zero critical/serious axe violations with stable rule IDs plus evidence, pass counts reported; no field-CWV, screen-reader session, or UX metric as PASS unless observed [G].
4. Verify, don't assert: visual claims need observed evidence; mobile visual inspection is rate-limited, so prefer programmatic checks (viewport sizes, keyboard, no-JS, reduced motion).
5. When an embedded preview refuses a width override, size the container, not the iframe.
6. Deliverable presentation: measured deltas carry the headline, then the sections verified, then the limitations — explicitly what was NOT measured (field CWV, screen-reader sessions, user interviews). No chatbot openers or closers, no restating the request, no narrating tool calls. [user standing preference]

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

## Visual-design phase map (v3 additions)

New v3 capabilities enter the same six phases; rule text lives once in Visual-design capabilities C65–C95. This table is ID-only.

| Phase | New rule IDs (reference only) |
|---|---|
| 1 DISCOVER | C65, C66, C67, C68, C95 |
| 2 DECIDE | C69, C70, C71, C72, C95 |
| 3 DESIGN | C73, C74, C75, C76, C78, C85, C89, C90 |
| 4 BUILD | C77, C78, C79, C80, C81, C82, C83, C84, C85, C86, C87, C88, C89, C90, C91, C92 |
| 5 GATE | C75, C81, C91, C92, C93, C94 |
| 6 SHIP | none — carry Q9 content-integrity evidence and the source pins into the Ship Package |

## Instalanding phase map (v5 merge)

New v5 capabilities enter the same six phases; their rule text lives once in Instalanding capabilities C102–C117. This table is ID-only.

| Phase | New rule IDs (reference only) |
|---|---|
| DISCOVER | C102, C103 |
| DECIDE | C104, C105, C106 |
| DESIGN | C107, C108, C109, C110, C111 |
| BUILD | C112, C113, C114, C115, C116 |
| GATE | C117 |
| SHIP | none |

## Two-build compare (with vs without a method or skill)

When the user asks to compare a method, skill, or build with and without something (this user
does this repeatedly), run these steps in order:

1. Freeze identical content, persona, and stack for both variants; if a baseline does not exist,
   build it with the same stack and content, without the skill/MVP and without the specialism.
2. Render both variants and capture evidence at desktop plus mobile (PNGs) before any edit.
3. Run the same automated audit on both (axe-core: zero critical/serious with stable rule IDs;
   report pass counts and the delta) and record it in the comparison.
4. Build the comparison page: two or more iframes at one shared viewport, desktop/mobile toggle
   buttons, and a side-by-side measured table with one column per variant. If an iframe refuses a
   width override, size the parent container, not the iframe (harness/extension CSS plus flex
   min-width:auto on iframes can pin the iframe to the parent width).
5. Record the write-up in COMPARISON.md: measured deltas, which sections were verified, and the
   limitations (what was NOT measured: field CWV, screen-reader sessions, user interviews).
6. Report first, explain never: measured deltas carry the headline, then the sections verified and the limitations. No chatbot openers or closers, no restating the request, no narrating tool calls. [user standing preference]

7. Breakage log (kept with the audit gate, not carried into the report):
   - scripts/payload-check.sh quotes its cross-origin pattern inside single quotes; a pattern that must
     contain both quote characters breaks with `unmatched ]`, because bash single quotes close at the
     first unescaped quote — `\'` is backslash plus the closing quote, never an escaped quote. Keep the
     pattern double-quoted (escape inner double quotes) and re-read the file before the run.

Scaffold the comparison page from templates/compare-page.html and enforce the lean rule with
scripts/payload-check.sh after each build.

## Multi-variant compare (three or four methods)

When the user asks to compare more than two methods or builds (three or four variants, the standard
now), run the two-build steps for the first baseline, then repeat for each remaining variant, always
using the same frozen content, persona and stack. Render every variant and capture evidence at
desktop plus mobile (PNGs) before any edit. Run the same automated audit on every variant (axe-core:
zero critical/serious with stable rule IDs; report pass counts and the delta for each) and record the
results in the comparison. Build the comparison page with two or more iframes at one shared viewport,
a desktop/mobile toggle button, and a side-by-side measured table with one column per variant. If an
iframe refuses a width override, size the parent container, not the iframe.

1. Freeze identical content, persona, and stack for all variants.
2. Render each variant and capture evidence at desktop plus mobile (PNGs) before any edit.
3. Run the same automated audit on every variant (axe-core: zero critical/serious with stable rule IDs;
   report pass counts and the delta) and record it in the comparison.
4. Record the write-up in COMPARISON.md: measured deltas, which sections were verified, and the
   limitations (what was NOT measured: field CWV, screen-reader sessions, user interviews).
5. Report first, explain never: measured deltas carry the headline, then the sections verified and the
   limitations. No chatbot openers or closers, no restating the request, no narrating tool calls. [user standing preference]
6. Breakage log (kept with the audit gate, not carried into the report):
   - scripts/payload-check.sh quotes its cross-origin pattern inside single quotes; a pattern that must
     contain both quote characters breaks with `unmatched ]`, because bash single quotes close at the
     first unescaped quote — `\'` is backslash plus the closing quote, never an escaped quote. Keep the
     pattern double-quoted (escape inner double quotes) and re-read the file before the run.

Scaffold the comparison page from templates/compare-page.html and enforce the lean rule with
scripts/payload-check.sh after each build.

Use templates/compare-site.html as the base for multi-variant comparisons; it is covered by the
same lean-payload and measured-table rules.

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
  2. Execute Q1–Q9 and attach evidence (rule IDs, screenshots, timings) to one report.
  3. Name the binding constraint and record every accepted tradeoff.
  4. Emit the Gate Report: per-gate scores, PASS / REVISE / BLOCK, binding constraint, evidence, tradeoffs.
- Entry gate: preview reachable and decisions complete; never gate an unrendered surface.
- Exit gate: all nine gates measured with evidence; verdict PASS (no BLOCK, no unresolved REVISE); constraint named, tradeoffs recorded.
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

Executed only in GATE. Nine measurable gates, each named once. Pass only if all nine are measured PASS with evidence; UNVERIFIED blocks PASS. Report the composite beside the binding constraint, never as a vanity number.

| Gate | Dimension | Canonical capability | Measurable bar |
|---|---|---|---|
| Q1 | Accessibility | C32 gate | 0 critical / 0 serious violations with stable rule IDs + evidence; keyboard-only pass; focus ≥3:1 contrast and ≥2 CSS px perimeter; targets ≥24×24 px (2.5.8); reflow clean at 320 px; no colour-only signalling; landmarks, H1→H2→H3 order, no-JS fallback. |
| Q2 | Performance | C21 gate | INP (not FID) p75 ≤ 200 ms; LCP ≤ 2.5 s; CLS ≤ 0.1; 0 long tasks > 50 ms on critical path; budget vetoes ≥1 proposed feature. |
| Q3 | Visual polish | C29 gate | 0 unresolved polish findings; 100% of visual values trace to DESIGN.md tokens (0 magic numbers); type scale, spacing rhythm, edge alignment conform; no generic placeholder imagery. |
| Q4 | No-generic-slop | C2 gate | 0 slop tells from the detector; every surface traces to the recorded direction; no default AI styling; anti-generic stance present at DESIGN and GATE. |
| Q5 | Motion craft | C15 gate | 100% of interactive states have timing/easing recorded in DESIGN.md; reduced-motion fallback verified; 0 unmotivated motion; micro-interactions ≤ 300 ms or documented exception. |
| Q6 | Award-bar score | C31 gate | Composite ≥ 8.0/10 on published CSSDA/Awwwards axes, no axis < 6.0; binding constraint named; tradeoffs recorded; score is a decision artifact, not a vendor claim. |
| Q7 | Creative-web GPU & shader integrity | C47 gate | 100% of GPU/paint/worklet features have a recorded capability check (C56), identical in preview and ship; verified WebGL2/Canvas 2D fallback at every target viewport for each GPU-dependent surface (C41, C52, C53); zero `glslangValidator` or bundler `check` errors with GPU property tests passing for every library block used (C44); beauty + debug PNG pair per shader stage and zero blank canvases; renderer/version set matches locked pins (three r186.1 or r187, R3F 9.8.2, never v10 alpha as stable); payload delta vs the no-WebGL baseline reported. Any blank canvas, missing fallback, compile error or unpinned renderer is a BLOCK. |
| Q8 | Motion & interaction fidelity | C59, C111, C115 gate | 100% of interactive states carry timing/easing and a verified reduced-motion fallback in the DESIGN.md motion-intent table; zero long tasks > 50 ms on the critical path during scrub/pin/smooth-scroll and zero non-compositor property animations in a scrub (C58, C64); compositor-only transform/opacity verified for every animated element; every animation > 5 s has a visible pause/stop/hide control; zero unsynced scroll triggers where smooth scroll is active (C62); award-rubric score computed at DECIDE with no axis < 6.0 and the binding constraint recorded. Layout-thrash scrub, missing pause control or unsynced trigger = REVISE; critical-path long task = BLOCK. The C100 animation audit is recorded and clear before PASS, and every spring/bounce, repeated-morph, cross-document and scroll/view-timeline surface conforms to C96, C97, C98 and C99 respectively; an unresolved finding under C96, C97, C98, C99 or C100 is REVISE and withholds PASS. |
| Q9 | Content integrity & brief fidelity | C74, C75, C94, C117 gate | 0 fabricated customers, quotes, reviews, logos, statistics, generic names, fake-perfect numbers or filler verbs in visible strings (every visible string traces to brief-sourced facts, with sample content flagged for confirmation and never presented as proof); none of the C75 named refuse-list devices present unless the pinned brief earns it; dark mode opened with hierarchy and brand parity verified in both modes. UNVERIFIED blocks PASS exactly as for Q1–Q8. |

Q7 and Q8 execute only in GATE; UNVERIFIED blocks PASS exactly as for Q1–Q6. Q7 measures GPU/shader integrity and Q8 measures motion sync/compositor behavior; neither overlaps Q1 a11y, Q2 CWV, Q5 intent-record or Q6 award-score metrics.

Q1–Q8 cover accessibility, CWV, visual polish, slop, motion, award score, GPU/shader integrity and motion fidelity. None verifies **content integrity, dual-mode parity or named refuse-list absence**. Q9 is added for exactly that gap; it adds no field-CWV or screen-reader claim and needs only observed evidence.

Q9 does not overlap Q4 (slop *tells* detector) — it checks fabricated *entities and figures*, enumerated refuse devices and dual-mode parity, none of which Q4 measures. It does not overlap Q1 (contrast/reflow) — it checks content truthfulness and mode parity, not conformance metrics.

v5 gate-bar extensions (ID-only reference): Q8 adds C111 and C115, Q9 adds C117. Q8 and Q9 metric text is unchanged; no new gate is created and operating law 3 is preserved.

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

### Visual-design capabilities C65–C95 (v3 merge)

One authoritative line each; every other v3 section references these IDs only. `[src: …]` tags are provenance pointers to the v3 source-to-rule map, not rule text.

65. C65 — Classify each surface by visitor-success mode — Persuade and Experience earn full-commitment, bold, distinct work, Operate and Read earn precision, restraint and familiar patterns — and persist that classification in the surface brief before any aesthetic choice. [src: I1, 2026-11-28]
66. C66 — Route every frontend request through one named intent-verb vocabulary spanning Build, Evaluate, Refine, Enhance, Fix and Iterate before any edit, with a context-aware no-argument menu and deprecated aliases. [src: I2, 2026-11-28]
67. C67 — At session start load durable PRODUCT.md truth, a DESIGN.md section map and the surface brief into the working set, treat a missing DESIGN.md as evidence-poor rather than greenfield, and never repair drift or run init as a side effect of an unrelated design task. [src: I3, 2026-11-28]
68. C68 — Before code, infer and state in one line the page kind, audience, vibe language and leaning system from brief signals, ask at most one clarifying question only when that read genuinely diverges, and let the authorized brief override every inferred default. [src: taste 1, V1 2026-05-25 / V2 2026-10-26 / S1 2026-11-28]
69. C69 — Set three named 1–10 globals — DESIGN_VARIANCE, MOTION_INTENSITY and VISUAL_DENSITY — from the brief or a use-case preset, gate every layout, motion and density decision on them, never invent aliases, and let an explicit brief requirement override any preset value. [src: taste 2, V1 2026-05-25]
70. C70 — Fill "something that belongs to the subject becomes the device the direction calls for" from a subject inventory and reject any sentence that still works when the nearest competitor is substituted. [src: taste 4, V2 2026-10-26]
71. C71 — When the brief reads as Microsoft, Google, IBM, Shopify, GitHub or UK public sector, install the official system package — Fluent, Material, Carbon, Polaris, Primer or GOV.UK, plus Atlassian and USWDS — never hand-roll its CSS, and allow exactly one system per project. [src: taste 5, V1 2026-05-25]
72. C72 — Proactively override named model biases with stated override paths — anti-center hero above variance four, anti-purple or lila, colour and shape consistency locks, a section-layout-repetition ban — and repay any removed ornament with scale, full content and subject-specific pictures rather than restraint. [src: taste 11, V1 2026-05-25 / V2 2026-10-26]
73. C73 — For a new web palette generate colour roles in OKLCH so lightness and chroma adjust predictably, choose hue from product meaning, map primitives to semantic tokens and verify AA contrast, generate tints with `color-mix(in oklab, …)` rather than raw lightness edits because browsers lack gamut mapping, use `contrast-color()` for readable text on dynamic backgrounds, add forced-colors token fallbacks, and declare no new dependency because every step is native CSS. [src: I4 2026-11-28 + MWG F15 2026-11-28]
74. C74 — Treat dark as a first-class mode by choosing one token strategy, keeping hierarchy and brand parity in both modes, avoiding pure black and pure white, respecting `prefers-color-scheme`, declaring `color-scheme` so UA scrollbars, form controls and canvas match the theme, and opening the page in both modes before finishing. [src: taste 10, V1 2026-05-25 + MWG F15.3 2026-11-28]
75. C75 — Before every UI edit enforce a named refuse list that bans a one-sided bar on a rounded box, gradient text, glass or blur as default decoration, nested cards, the hero-metric template, kicker or eyebrow labels, serif-as-premium shortcuts, a yellow-cream ground with terracotta or rust, rows of three identical icon feature cards and em-dashes beyond four per page, readmitting a default only when the brief earns it and treating a total em-dash ban only as a brief-level tightening. [src: I6 2026-11-28 + taste 8 V1/V2]
76. C76 — Define one semantic stacking scale in the order dropdown → sticky → modal-backdrop → modal → toast → tooltip and ban arbitrary values such as `999` or `9999`. [src: I5, commit 9ffd321 2026-05-28] [G: literal rule absent from HEAD v4.11.1 SKILL.md — re-verify against a pinned release before binding]
77. C77 — Animate accordions and menus to auto or max-content with `interpolate-size` or `calc-size()` instead of max-height hacks, keep one end a fixed length, and wrap `calc-size()` in `@supports` behind a static sizing fallback. [src: MWG F1, 2026-11-28]
78. C78 — Size components from their own available width with `@container`, vary layout by child presence and descendant state with `:has()`, react higher-order density and theme tokens through `@container style()`, scale internal spacing and type with container query units, and ship a selector or viewport-unit default before the modern override. [src: MWG F2 + F16.2, 2026-11-28]
79. C79 — Move tab underlines, tether dropdowns and popovers, and flip tooltip arrows with anchor positioning so overlays flip at viewport edges, falling back to a static active-tab border, a manual overlay or a hidden arrow where anchor support is absent. [src: MWG F3, 2026-11-28]
80. C80 — Animate DOM insertion and removal, `display:none` toggles, and dialog or popover entry into and out of the top layer with `@starting-style` plus `allow-discrete` and `overlay`, letting unsupported browsers show and hide instantly while still honoring reduced motion. [src: MWG F4, 2026-11-28]
81. C81 — Choreograph view transitions beyond the base rule with same-document morph of persisting elements, cross-document transitions started only after critical CSS and JS are parsed, directional forward and back classes and subtree scoping, plain navigation as the fallback, and C56 detection for the contested cross-document Firefox case. [src: MWG F5, 2026-11-28]
82. C82 — Drive scroll reveals, parallax depth, scrollytelling, progress bars, snap-state sync and sticky stuck-state from `view()` and `scroll()` timelines, `scrollsnapchange` and scroll-state queries, keeping every scrubbed property on transform and opacity and supplying a static or IntersectionObserver fallback. [src: MWG F6, 2026-11-28]
83. C83 — Use native `<dialog>` for modal and non-modal overlays to get semantics, focus handling, top layer and Esc for free, toggle them with `commandfor` and `command` invokers, close them with `closedby` plus a JS hit-test fallback, and contain background scroll with `overscroll-behavior` as progressive enhancement. [src: MWG F7, 2026-11-28]
84. C84 — Build forms on correct `autocomplete`, `type` and `inputmode` values, theme `:autofill` fields, tint native controls with `accent-color` behind an `@supports not` custom fallback, and sync `aria-invalid` with the visual `:user-invalid` state so errors are announced only after interaction. [src: MWG F8, 2026-11-28]
85. C85 — Parameterize one CSS mask icon system with `currentColor` and inheritable tokens while keeping decorative icons hidden from assistive tech, theme browser-generated UI including scrollbars with `scrollbar-color` and `scrollbar-width`, `::selection` and form controls, and keep scrollbars legible under forced-colors because native CSS suffices and no widget dependency is needed. [src: MWG F9 + F10, 2026-11-28]
86. C86 — Keep a semantic `<table>` with sticky headers and a stacked small-screen presentation rather than a div-based table, and progressively enhance it with clickable column-header sorting while keeping it readable without JavaScript. [src: MWG F11, 2026-11-28]
87. C87 — Honor OS text scale with relative units and the `text-scale` meta without overriding root font size when opted in, add arrow-key focus only to composite widgets using live geometry, hide content with `<details>` or `hidden="until-found"` so find-in-page and deep links still reach it, and keep truncated text in the DOM while revealing the full value visually. [src: MWG F12, 2026-11-28]
88. C88 — Keep the Q2 budget but attribute poor INP with Event Timing and Long Animation Frames entries, yield long synchronous work with `scheduler.yield()` and a `setTimeout` fallback, set `fetchpriority="high"` on the LCP image, and suspend off-screen canvas rAF and polling with `content-visibility` or IntersectionObserver. [src: MWG F13 + F14, 2026-11-28]
89. C89 — Use unitless line-height and `clamp(rem, rem+vw, rem)` for type that survives 200% zoom and 320px reflow, use `text-box` and `text-fit` for equal-width headline lines with a tight line-height no-op fallback, and use `text-wrap` `balance` on headings and `pretty` on short paragraphs deliberately. [src: MWG F16.1/.3/.4, 2026-11-28]
90. C90 — Specify gradient and `color-mix()` interpolation with `in oklab` or `in oklch` behind `@supports`, clip organic shapes with `mask-image` rather than geometric `clip-path`, combine masks for notches while keeping text outside the mask, fade teasers with a gradient mask rather than a translucent overlay, and animate `translate`, `rotate` and `scale` individually. [src: MWG F17, 2026-11-28]
91. C91 — For visual iteration pick elements in the running browser, generate distinct variants hot-swapped through the dev server's HMR, and accept, discard or steer them against a durable session journal while preserving incumbent identity until the user states redesign intent. [src: I7, 2026-11-28]
92. C92 — Verify rendered work with one shot per batched look at the sizes it ships at, run the contrast, spacing, type and state checks together against that single render, and fix everything one look shows before capturing again. [src: I8, 2026-11-28]
93. C93 — At 1440, 768 and 390 screenshot the built page and critique only the pictures with a 14-pass rubric and Awwwards weights, fix the top three findings, re-inspect and repeat at most three rounds. [src: taste 6, V2 2026-10-26]
94. C94 — Audit every visible string before shipping so invented customers, quotes, reviews, logos, statistics, generic names, fake-perfect numbers and filler verbs are deleted or replaced with brief-sourced facts, with sample content listed for client confirmation and never presented as proof. [src: taste 9, S1 2026-11-28 / V1 / V2]
95. C95 — Detect greenfield, preserve or overhaul mode first, audit the existing brand tokens, IA, content and SEO baseline before touching anything, preserve slugs, nav labels, form names and analytics events, modernise in the risk order type, spacing, colour, motion, recomposition, replacement, and prove the result with before and after screenshots at every width. [src: taste 12, V1 2026-05-25 / V2 2026-10-26]
96. C96 — Approximate spring and bounce in CSS with `linear()` stop lists generated by sampling the curve, never hand-write a native `spring()` function because CSS has none, and escalate to a JS spring only for velocity-reactive motion. [E] retrieved 2026-11-28 — https://developer.chrome.com/docs/css-ui/css-linear-easing-function
97. C97 — Reuse one `view-transition-class` across repeated morphing elements instead of restating per-element name and keyframe declarations, and treat view-transition types as progressive enhancement because engine support is uneven. [E] retrieved 2026-11-28 — https://developer.chrome.com/blog/view-transitions-in-2025
98. C98 — Opt in to same-origin cross-document view transitions at both ends with `@view-transition { navigation: auto }`, customize the transition through `pageswap` and `pagereveal`, and keep plain navigation as the fallback when either end or the browser does not opt in. [E] retrieved 2026-11-28 — https://developer.chrome.com/docs/web-platform/view-transitions/cross-document
99. C99 — Declare `animation` before `animation-timeline` because the `animation` shorthand resets `animation-timeline`, and keep a static or IntersectionObserver fallback where the view timeline is unsupported. [E] retrieved 2026-11-28 — https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Scroll-driven_animations/Timelines
100. C100 — Run a deterministic animation audit that fails on unregistered plugins, orphan tweens with no owned lifecycle, missing reduced-motion branches and layout-property animation, and record it before Q8 can PASS. The audit also fails on any animated reveal that leaves rendered text-opacity below 1 or a contrast break on the frame it ships at: run it at rest and again after every state change (a case-note toggle through a shared-view-card transition is the pattern to catch), and measure contrast on the rendered frame, not only on token values. [E] retrieved 2026-11-28 — https://github.com/mehShekari/gsap-motion
101. C101 — Before adding any animation runtime (GSAP, Motion, anime.js, three.js/R3F, lottie-web/dotLottie or an equivalent package), record a named native-inadequacy reason for the specific surface need after the C63/C82 native path has been ruled out, attach one official published bundle figure or, when only vendor or self-reported numbers exist, one figure explicitly marked [C] and never pinned as a claim, and provide a tested reduced-motion and no-runtime fallback; Q2 holds budget veto over the addition, and a missing reason, missing figure or missing fallback blocks it. [I] retrieved 2026-11-28 — https://web.dev/articles/animations-and-performance

### Instalanding capabilities C102–C117 (v5 merge)

One authoritative line each; every other v5 section references these IDs only.

102. C102 — Publish the artifact library as a compact machine-readable catalog whose records carry slug, title, description, category, theme, added, bestFor, style, sections, stack, credits, files, liveDemo, page and prompt size, plus flat agent endpoints (llms.txt, prompts.json, p/<slug>.txt); on selection, read the index whole as the first step, shortlist two or three records by bestFor/style/stack metadata, and read the record's README rather than its HTML. [DISCOVER] [E]  (from: C-001, C-002, C-003, C-004, C-005, C-008, C-014, C-089, C-090, C-092)
103. C103 — Route each request to the correct artifact family (pages, systems, motion, videos, icons or products) before choosing an asset, and follow the study's "Pairs with" list to pull companion pages and systems into the composition. [DISCOVER] [E]  (from: C-006, C-007)
104. C104 — Treat the shipped code as the specification and the one-line instruction as intent, not the reverse; when the user names a framework, follow the conversion prompt to translate the page without changing what renders, and otherwise copy the single-file artifact and adapt it. [DECIDE] [E]  (from: C-009, C-010, C-050)
105. C105 — Treat tokens plus prefixed, scoped components as the portable reuse unit, and restyle a system by consuming its documented conventions - its README, <slug>.css and specimen markup - instead of redrawing components. [DECIDE] [E]  (from: C-011, C-015)
106. C106 — Select a motion study from its choreography table - what moves, from when to when, on which ease, and which inputs drive it - before committing to a motion dependency. [DECIDE] [E]  (from: C-012)
107. C107 — Derive every neutral, hairline and placeholder from the core palette with color-mix(in oklab, ...) and never introduce a new grey; alternate section tones down the page, re-point foreground/background/rule tokens with a per-section tone attribute, lay a grain or frost veil over dark surfaces, and change the look by editing tokens only. [DESIGN] [E]  (from: C-016, C-017, C-034, C-036, C-045)
108. C108 — For fill-width display words set size from letter count in container query units inside a container-type: inline-size parent with a letter-count variable, switch one word per heading to italic serif, and set labels, dates and chips in mono capitals with wide tracking. [DESIGN] [E]  (from: C-018, C-019, C-020, C-035)
109. C109 — Give a system structural character rather than generic rounded cards: commit to one material metaphor, use a signature structural motif (brackets, notches, tickets, folder tabs), apply hard unblurred offset shadows for brutalist and comic registers, and allow only one focus accent per screen. [DESIGN] [E]  (from: C-022, C-023, C-027, C-028)
110. C110 — Draw imagery in code as canvas or inline SVG rather than substituting stock photography, seed generative art so a seed reproduces the same picture, and compose illustrations in a fixed-aspect stage with per-layer depth attributes for parallax; scoped per system, not repo-wide. [DESIGN] [E]  (from: C-013, C-024, C-025, C-026)
111. C111 — When two springs run at once give them different periods so the eye follows the opened element, and record both timings in the motion-intent table. [DESIGN] [E]  (from: C-066)
112. C112 — Compose layout and components so they port intact: use auto-fit minmax grids that collapse on phones without a breakpoint, scope every component under a prefixed root class so the system cannot restyle the host page, drive state from data attributes on the nearest root, tag every top-level region with data-section in document order, and lift a section with its element, its CSS rules and its :root tokens. [BUILD] [E]  (from: C-030, C-031, C-032, C-033, C-044)
113. C113 — Ship each page as one HTML file with every asset inlined and openable from disk with no build step; load fonts with preconnect plus a single stylesheet link, and inline images as base64 data URIs to preserve the single-file promise - retaining the no-build claim but not an unqualified no-dependencies claim. [BUILD] [E]  (from: C-041, C-056, C-074)
114. C114 — Wrap an artifact in an adaptation contract: open with a MAP header comment that maps tokens, sections, scripts and assets, add an ADAPTING block that names exactly what breaks under naive edits, write the one-shot prompt as a short instruction followed by the complete HTML, and structure motion prompts with named sections for stage, choreography, things that break and the floor. [BUILD] [E]  (from: C-042, C-043, C-047, C-048)
115. C115 — Register animatable custom properties with @property before keyframing; use sibling-index()/random() only behind @supports with inline-index and seeded-jitter fallbacks; quantize waves with round(down, height, 8px); wrap infinite-loop positions with modulo inside a modifier; and add film grain with an inline feTurbulence SVG filter. [BUILD] [E]  (from: C-057, C-059, C-060, C-065, C-077)
116. C116 — Synthesize audio only after a user gesture and expose a sound toggle so the page is silent until the user opts in. [BUILD] [E]  (from: C-071)
117. C117 — Treat publishing hygiene as a gate: keep the attribution line as a comment at the top of every produced file, retain Built on attribution when redistributing a borrowed component, do not hotlink another site's images or assets when adapting a page, and ship under MIT while retaining attribution obligations and disclosing fictional assets. [GATE] [E]  (from: C-049, C-084, C-085, C-091)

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

### Visual-design source pins (v3, 2026-11-28)

Dated point-in-time pins; each row carries its own dated source. Both taste commits are recorded because their bodies contradict: v2.2 is the shipped body, v1.5 is provenance only.

| Component | Pin | Date / status | Source URL |
|---|---|---|---|
| impeccable | v4.11.1 (HEAD `SKILL.md` `version: 4.11.1`) | retrieved 2026-11-28 | https://www.skills.sh/pbakaus/impeccable/impeccable ; https://raw.githubusercontent.com/pbakaus/impeccable/HEAD/.agents/skills/impeccable/SKILL.md |
| impeccable semantic z-index (C76) | commit `9ffd3211d554783a010273fe0a34239f5df51fcb` | 2026-05-28; **absent from HEAD v4.11.1** [G] | https://github.com/pbakaus/impeccable/commit/9ffd3211d554783a010273fe0a34239f5df51fcb |
| design-taste-frontend (shipped body) | v2.2, commit `e96625ecb815` | 2026-10-26 | https://raw.githubusercontent.com/leonxlnx/taste-skill/e96625ecb815/skills/taste-skill/SKILL.md |
| design-taste-frontend (provenance) | v1.5, commit `56f8305988da` | 2026-05-25 | https://raw.githubusercontent.com/leonxlnx/taste-skill/56f8305988da/skills/taste-skill/SKILL.md |
| modern-web-guidance catalog | 210 live ids; retrieve command `npx -y modern-web-guidance@latest list --json` | retrieved 2026-11-28 | installed catalog; four gated volatile ids excluded (§6 gap 16) |

Install counts (impeccable 438.9K vs brief 439.4K; taste 836.4K vs brief 833.8K) are [C] directional and are **not** pins or claims.

### Instalanding source pins (v5, 2026-11-28)

Dated point-in-time pins; each row carries its own source. Declared library versions are not promoted to pins.

| Component | Pin | Date / status | Source URL |
|---|---|---|---|
| instalanding.ai repository | commit `6707b31af5bfa63b8aa26549c582a714bc7a762e` | retrieved 2026-11-28 (clone mtime 04:39 UTC) | https://github.com/RayVelez27/instalanding.ai |
| instalanding.ai raw prefix | same commit, raw file access | retrieved 2026-11-28 | https://raw.githubusercontent.com/RayVelez27/instalanding.ai/6707b31af5bfa63b8aa26549c582a714bc7a762e/ |

Declared, **not** promoted to pins (self-reported [C]): gsap 3.12.5 / 3.13.0,
lenis 1.3.4 / 1.3.27, three r128 / 0.169 / 0.170, roughjs 4.6.6 (from the 40 page
READMEs that name CDN libraries). These stay out of the version table.

## Canonical skill registry

One row per source skill id — every id mapped exactly once. Phase = flow phase(s) served; rule = canonical capability / quality gate. Commands are documented-only (never executed): installable ids use the ecosystem form `npx skills add <id>`; host equivalent `hermes skills install <identifier>` is observed in local CLI help [E]. OMH-managed local ids arrive via `omh install --full` — no per-skill install flag exists [G].

| Source skill id | Phase | Rule | Documented install command (never executed) |
|---|---|---|---|
| anthropics/skills@frontend-design | DECIDE | C1, C2 | `npx skills add anthropics/skills@frontend-design` |
| anthropics/skills@theme-factory | DECIDE | C9 | `npx skills add anthropics/skills@theme-factory` |
| anthropics/skills@canvas-design | DESIGN | C17 | `npx skills add anthropics/skills@canvas-design` |
| anthropics/skills@web-artifacts-builder | DESIGN | C18 | `npx skills add anthropics/skills@web-artifacts-builder` |
| leonxlnx/taste-skill@design-taste-frontend | DISCOVER / DECIDE / DESIGN / GATE | C1, C10, C29, C30, C68, C69, C70, C71, C72, C74, C75, C93, C94, C95 | `npx skills add leonxlnx/taste-skill@design-taste-frontend` |
| leonxlnx/taste-skill@high-end-visual-design | DECIDE | C1 | `npx skills add leonxlnx/taste-skill@high-end-visual-design` |
| nextlevelbuilder/ui-ux-pro-max-skill@ui-ux-pro-max | DECIDE | C1, C8 | `npx skills add nextlevelbuilder/ui-ux-pro-max-skill@ui-ux-pro-max` |
| pbakaus/impeccable@impeccable | DECIDE / BUILD / GATE | C2, C28, C65, C66, C67, C73, C75, C76, C91, C92 | `npx skills add pbakaus/impeccable@impeccable` |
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
| modern-web-guidance | DESIGN / BUILD / GATE | C20, C73, C74, C77, C78, C79, C80, C81, C82, C83, C84, C85, C86, C87, C88, C89, C90 | `omh install --full` |
| ascii-video | DESIGN | C14 | `omh install --full` |
| manim-video | DESIGN | C14 | `omh install --full` |
| dogfood | GATE | C30 | `omh install --full` |
| omh-materials-package | SHIP | C39 | `omh install --full` |
| omh-lifecycle-growth | SHIP (operate) | C40 | `omh install --full` |
| omh-verification-gate | SHIP | C38 | `omh install --full` |
| omh-product-discovery-validation | DISCOVER | C3 nearest path [G] | `omh install --full` |

Coverage: 20 installable + 22 local catalog ids + 2 gap-adjacent ids (`omh-verification-gate`, `omh-product-discovery-validation`) = 44 rows, no duplicates. Named capability gaps with no installable id [G]: C3 UX research, C6 token-spec tool, C13 concept diagrams, C16 motion spec, C19 artifact serving, C25 component-library authoring, C33 a11y remediation, C35 screenshot-to-code, C36 Figma-frame-to-code. No command above was executed.

v3: the `pbakaus/impeccable@impeccable`, `leonxlnx/taste-skill@design-taste-frontend` and `modern-web-guidance` rows above were extended; no new source id was added.

### Creative-web registry additions (v2)

Fifteen new source ids (11 v2 + 4 v4), none present in the 44-row table above; 59 rows total, no duplicate ids. Counts are self-reported [C] and directional only, never ship-time claims. Install commands are documented-only (never executed).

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
| iart-ai/web-animation-skills | BUILD / GATE | C57, C58, C59, C100 | 9 skills; 12.1K total installs [C] | `npx skills add iart-ai/web-animation-skills` | https://github.com/iart-ai/web-animation-skills |
| LottieFiles/motion-design-skill | DESIGN | C55 | 3.7K stars (2.0K reported elsewhere) [C] | `npx skills add LottieFiles/motion-design-skill` | https://github.com/LottieFiles/motion-design-skill |
| delphi-ai/animate-skill | DESIGN / BUILD | C15, C64 | 179-line SKILL.md; count [G] | `npx skills add https://github.com/delphi-ai/animate-skill --skill animate` | https://github.com/delphi-ai/animate-skill |
| greensock/gsap-skills | DECIDE / BUILD / GATE | C57, C58, C59, C60, C61, C62, C101 | 8 first-party skills [C] | `npx skills add https://github.com/greensock/gsap-skills` | https://github.com/greensock/gsap-skills |
| mehShekari/gsap-motion | GATE | C100, C101 | 22 commands; 30-rule `audit-gsap` [C] | `npx skills add mehShekari/gsap-motion` | https://github.com/mehShekari/gsap-motion |
| tarouco/motion-design-agent-skills | DISCOVER / DECIDE / BUILD / GATE | C101 | 1 plugin with orchestrator, 5 motion workflows, GSAP/LottieFiles references, site-motion gate [C] | `npx --yes skills add tarouco/motion-design-agent-skills -a hermes-agent -g -y` | https://github.com/tarouco/motion-design-agent-skills |
| qualixar/brief2motion | BUILD / GATE | C101 | count [G: none reported in the dossier] | `npx skills add qualixar/brief2motion` | https://github.com/qualixar/brief2motion |

Gap [G]: no listed skill targets WebGPU compute/GPGPU, WGSL verification or WebGPU `RenderPipeline` post-processing; no listed skill ships a WGSL verifier. The `cloudai-x/threejs-skills` umbrella (13 skills, 275.4K total installs) is documented at https://www.skills.sh/cloudai-x/threejs-skills and pins the r186 checks; `gokayfem/shader-skills` ships 186 GLSL functions across 20 modules at https://github.com/gokayfem/shader-skills.

### Instalanding registry addition (v5)

One new source id, not present in the tables above; 60 rows total, no duplicate ids. The acquisition path is a documented repository clone, never executed; no packaged skill install id exists [G]. Install commands are documented-only (never executed).

| Source skill id | Phase | Rule | Documented install command (never executed) | Source URL |
|---|---|---|---|---|
| RayVelez27/instalanding.ai | DISCOVER / DECIDE / DESIGN / BUILD / GATE | C102–C117 | repository clone from the Source URL (documented only, **never executed**; no per-skill install id [G]) | https://github.com/RayVelez27/instalanding.ai |

Note: this is a pinned artifact library, not a packaged skill id; the repository-clone
acquisition path is recorded and was **not** run.

## Contested claims excluded from binding decisions (v2)

Every item below is [C]. None enters C41–C64, the registry, the pins or a Q7/Q8 verdict. Operating law 5 and DECIDE action 5 govern them.

- three.js lane: install counts for `cloudai-x/threejs-skills/threejs-shaders` diverge across skills.sh/creator/aggregators (direction only); Safari WebGPU support conflicts between caniuse and gpuweb sources (secure-context + OS check required); "WebGPU production-ready" is a direction, not a guarantee; R3F v10.0.0-alpha.6 is alpha and never a stable pin; `PCFSoftShadowMap` removal in r186 is a migration, not a safe API; FID is obsolete (R17).
- Generative lane: WebGPU coverage and 15–30× compute gains are benchmark-dependent — never cite one multiplier; WebGPU v2 features are draft; "WebGPU is the default graphics layer" is migration-in-progress with WebGL2 as the floor; no universal Lottie-vs-Rive winner (dotLottie state machines are not native Rive equivalents); Awwwards and CSSDA rubrics are separate and never merged into one score (C31, Q6); "WebGL is dead" is false while WebGL2 remains the floor and SMIL is supported; runtime totals are directional; the W3C spec-state conflict (CRD 2026-01-29 vs a cited CR draft 2026-09-15 vs WGSL CRD 2026-11-26) is unresolved and not a binding pin.
- Motion lane: GSAP "100% free" is license-qualified since 3.13 — check the Standard License text; cross-document View Transitions are not shipped in Firefox as of 2026-11-27; scroll-driven animation global support is below universal and needs a fallback; Motion `layout`/`layoutId` superiority is blog opinion (A/B build, not fact); Motion One vs Framer Motion is a category error since the 2025 merge; scroll animation is not a performance guarantee — compositor-only applies to transform/opacity; 2026 award/trend statistics are self-reported (R18–R21).
- Gap [G]: re-verify counts at skills.sh before any ship-time claim; the pin set must be re-pulled before republishing.
## Merge dedup ledger (v2)

Already covered by C1–C40/R1–R21 and deliberately not re-issued: generative no-slop + no-JS fallback (C14/C2/R7/Operating law 1), pre-build scoring (C31/Q6), generic reduced-motion gating (R1/R2/R4/C15/Q5), performance-budget binding (Q2/R17/C21), WCAG 2.2 AA additions (R1/R2/Q1), and the eight pre-existing generative/motion skill ids already in the registry.

Retained once with narrow scope: C48/C49/C50 (cost, GPU metrics, renderer pins), C52/C54/C56 (feature detection, SVG ladder, BUILD record), C61/C64 (plugin specifics, WAAPI footprint). No C41–C64 rule text appears outside its home section; Q7 and Q8 introduce no metric overlap against Q1/Q2/Q5/Q6.

## Visual-design gap ledger (v3)

Statuses: **COVERED** (an issued rule or existing C/Q rule explicitly handles it), **RESOLVED** (contradiction settled by a conflict rule), **HANDLED** (no binding claim issued), **DEFERRED** (build decision, not covered), **OPEN** (unverified/contested, not covered), **EXCLUDED** (out of scope, not covered), **DONE**. No item below is marked COVERED unless a specific rule id is named; script/build and contested items are explicitly **not** covered.

| # | Source | Gap | Status | Handling / rule |
|---|---|---|---|---|
| 1 | impeccable | Semantic z-index literal rule is in commit 9ffd321 (2026-05-28) and skills.sh summary but absent from HEAD v4.11.1 SKILL.md | OPEN | C76 issued with `[G]` provenance caveat; re-verify against a pinned release before binding — **not** treated as present-tense v4.11.1 |
| 2 | impeccable | Install counts disagree (438.9K skills.sh vs 439.4K brief); 4.8.0 cache vs 4.11.1 curl | HANDLED | [C] directional only; no count in rules, pins-as-claims or gates |
| 3 | impeccable | Native platform refs (`ios.md`, `android.md`, `audit.native.md`, `adapt.native.md`), `doctor`/`CONTEXT_STALE` drift, design-detector hooks, comp-first vs code-first build path not extracted | EXCLUDED | Out of TASK scope; no capability claimed |
| 4 | impeccable | I4 OKLCH must reconcile with DTCG 2025.10 (R6) and C6 contrast; no colour-space rule existed | COVERED | C73 maps primitives → semantic tokens, verifies AA contrast and declares no new dependency; C6/R6 untouched |
| 5 | impeccable | No coverage claimed beyond the eight capabilities | HANDLED | Critique scoring, audit 5×0–4 and polish triage map to C27/C28/C29/C30 and are not re-issued |
| 6 | taste | Lineage split: v1.5 + S1 summary vs shipped v2.2 body | RESOLVED | Shipped v2.2 is authoritative; v1 rules issued only where S1 still advertises; brief precedence (conflict rule 1) prevents assuming both in force |
| 7 | taste | Em-dash contradiction: v1 total ban vs v2 `lint.mjs:97` WARN >4 / copy.md "one or two read as writing" | RESOLVED | C75 default = WARN beyond four; total ban is a brief-level tightening only |
| 8 | taste | Serif contradiction: v1 editorial/luxury restriction vs v2 library + serif-as-premium ban | RESOLVED | C75 bans only the serif-as-premium shortcut, not serif itself |
| 9 | taste | Dark contradiction: v1 dual-mode default vs COR dark-only-when-palette-calls | RESOLVED | C74 dual-mode default applies when the brief or dealt palette calls for dark; no pure black/white in either case |
| 10 | taste | Dials contradiction: v1 gates everything globally vs v2 has no dial mechanism | RESOLVED | C69 keeps dials as brief/preset inputs and explicitly lets the brief override any preset value |
| 11 | taste | `draw.mjs` direction dealer is executable script behavior | DEFERRED | Not issued as a rule; overlaps C8 (curated catalog lookup); porting is a build decision — **not covered** |
| 12 | taste | `inspect.mjs` house-style measurement is executable script behavior | DEFERRED | Not issued as a rule; overlaps Q1/Q3/Q4 evidence gates; porting is a build decision — **not covered** |
| 13 | taste | Evidence limits: install counts, study percentages, 21 model jurors on still frames, fashion bias | HANDLED | No percentage or juror score promoted to a binding gate; Q6 remains the published-axes artifact |
| 14 | taste | "50+ pre-flight checklist" advertised on S1 with no numbered pin at either commit | EXCLUDED | Not cited loosely; no rule invented — **not covered** |
| 15 | taste | Re-check rows 6, 8, 11, 12 against new impeccable rule ids | DONE | Checked: row 6 → C93 (no I overlap), row 8 → C75 (merges I6), row 11 → C72 (no I overlap), row 12 → C95 (no I overlap) |
| 16 | MWG | Four gated volatile guides (`apply-webgl-shaders`, `interactive-content-in-3d-scenes`, `export-html-media-from-canvas`, `custom-text-decorations`); bodies withheld, opt-in not run | OPEN | No rule issued; no quote invented; unlock command intentionally not executed — **not covered** |
| 17 | MWG | ~25 component-recipe guides unselected | COVERED | C24 + D1–D7 own component sourcing (shadcn/Radix/headless); native recipes not mirrored to avoid duplication |
| 18 | MWG | Narrow scroll/gesture recipes unselected (`pull-to-reveal`, `swipe-to-*`, `drag`, `2d-panning`, etc.) | DEFERRED | Q8 gates scrub/snap sync generically and C82 carries cross-family scroll patterns; narrow recipes not individually issued — **not marked covered** |
| 19 | MWG | Out-of-scope catalog families (WebMCP/agentic, passkeys/security, Temporal, on-device language, WASM/C++, PWA install) | EXCLUDED | Not visual/UI capabilities |
| 20 | MWG | Cross-document View Transitions conflict: guide lists Firefox 144 vs SKILL.md line 480 "not shipped in Firefox at 2026-11-27" | OPEN | C81 routes to C56 runtime detection + plain-navigation fallback; claim stays [CONTESTED], excluded from binding decisions — **not covered** |
| 21 | MWG | Four guides emit no Baseline line (`responsive-table`, `spatial-navigation`, `color`, `typography`) | HANDLED | Policies are guide-prescribed only; no tier invented; C86/C87/C73/C89 carry inline fallbacks |
| 22 | MWG | `legacy-scan` not run | EXCLUDED | Out of SCOPE; catalog capability gaps only, no codebase findings |
| 23 | synthesis | New native CSS features add payload/compat cost | COVERED | Q2 budget + C48/C49/C50 + Q7 unchanged; every Newly/Limited feature in C77–C90 has a static fallback; no third-party runtime added |
| 24 | synthesis | Q9 must not assert unobserved metrics | COVERED | Operating law 3 + "No evidence, no PASS" standing rule; Q9 UNVERIFIED blocks PASS and makes no field-CWV or screen-reader claim |

Count: **24 gaps** (0 falsely marked covered — every COVERED row names its rule id; all script, contested and out-of-scope rows are explicitly DEFERRED/OPEN/EXCLUDED).

## Visual-design dedup table (v3)


Every one of the 77 source candidates (8 impeccable + 12 taste + 57 MWG) has a destination. **Dropped overlaps** name the existing rule that already covers them; **consolidated** means the candidate became part of a single new rule (not a second copy).

### 7a. Impeccable (8/8 promoted)

| Candidate | Destination | Rationale |
|---|---|---|
| I1 mode-dependent ambition | C65 | No C rule classifies by visitor-success mode; C1/C48 do not |
| I2 intent-verb taxonomy | C66 | C27/C28/C29 are single capabilities, no routing vocabulary |
| I3 PRODUCT.md/DESIGN.md loading | C67 | C5 authors a contract; C4 emits a scoped brief; neither loads durable product truth at session start |
| I4 OKLCH palette | C73 | Merged with MWG F15; no C rule names a colour space |
| I5 semantic z-index | C76 | No C/D rule names a stacking order; issued with provenance caveat |
| I6 named refuse list | C75 | Merged with taste row 8 into one refuse list; C2/Q3 name no specific bans |
| I7 live-browser variant picking | C91 | C19 is artifact serving, C30 is gate capture; neither has an HMR accept/discard loop |
| I8 batched shot cadence | C92 | C30 is a GATE verdict, not a during-edit one-render-per-batch loop |

### 7b. Design-taste (10 promoted, 2 dropped)

| Candidate | Destination | Rationale |
|---|---|---|
| 1 brief-first design read | C68 | C4 emits "no visual or stack decisions"; C1 decides at DECIDE; neither makes a pre-code Design Read |
| 2 three intensity dials | C69 | No global scalar controls in C/Q; brief precedence added |
| 3 20 directions / 247-site `draw.mjs` | **DROPPED — duplicate of C8 + build decision** | C8 already searches a curated catalog of systems/styles/palettes; the script is build behavior, not a text rule (gap 11) |
| 4 concept-from-subject | C70 | C1/Q3 require a direction but supply no subject template or competitor-substitution test |
| 5 official design-system selection | C71 | D1/D5/D6 cover Radix/shadcn/MUI; no brief→official-package map or one-system-per-project ban |
| 6 three-width screenshot jury | C93 | C30 captures viewports and C31/Q6 hold Awwwards weights; the screenshot-only 14-pass fix-top-three/three-round loop is the delta |
| 7 `inspect.mjs` measurement | **DROPPED — duplicate of Q1/Q3/Q4 + build decision** | Q1/Q3/Q4 are the evidence gates; the scripted meter is build behavior, not a text rule (gap 12) |
| 8 anti-slop bans | C75 | Merged with I6; C2/Q4 detect slop generically but name no exact strings/colours/card pattern |
| 9 hallucinated-string audit | C94 | Q4/Q2 police slop tells, not fabricated entities/figures; Q9 is its gate |
| 10 dark-mode protocol | C74 | Merged with MWG F15.3; no C rule has dual-mode token swap or both-mode viewing |
| 11 bias-correction | C72 | R18–R21 mark trends contested; no named bias directives or anti-restraint correction existed |
| 12 redesign protocol | C95 | C7 extracts tokens and C26 plans preview-first refactors; neither classifies redesign mode or protects SEO slugs/nav/form/analytics |

### 7c. MWG (57 candidates → 14 consolidated new rules; 0 new duplicates)

Sub-rules within a family are consolidated into one capability; they are **not** re-issued as separate rules, which is where duplicate text would otherwise arise. Guardrails prevent duplication against existing rules.

| Family / candidate | Destination | Guardrail vs existing rule |
|---|---|---|
| F1.1 `animate-to-intrinsic-sizes` | C77 | C64 covers WAAPI, not size keywords — new capability |
| F1.2 `calculate-with-intrinsic-sizes` | C77 | same capability as F1.1, consolidated |
| F2.1 `size-aware-styling` | C78 | D3 names `@container` generically but issues no rule — new capability |
| F2.2 `content-based-styling` | C78 | consolidated; `:has()` child-state is the delta |
| F2.3 `child-state-based-styling` | C78 | consolidated |
| F2.4 `design-token-reactivity` | C78 | consolidated; `@container style()` + selector default |
| F3.1 `anchor-positioning-tab-underline` | C79 | D3 labels anchor positioning Newly available with no rule — new capability |
| F3.2 `viewport-aware-dropdowns` | C79 | consolidated |
| F3.3 `position-aware-tooltips` | C79 | consolidated |
| F4.1 `animate-element-entry-exit` | C80 | C15/Q5 cover motion intent, not entry from `display:none` — new capability |
| F4.2 `animate-to-from-top-layer` | C80 | consolidated; `overlay` Limited fallback |
| F5.1 `same-document-transitions` | C81 | C63 covers base `@view-transition`; C81 takes only the morph/scoping/load/direction specifics — partial overlap, scoped |
| F5.2 `cross-document-transitions` | C81 | consolidated; Firefox case stays contested (gap 20), C56 detect + plain fallback |
| F5.3 `directional-navigation-transitions` | C81 | consolidated |
| F5.4 `scoped-component-transitions` | C81 | consolidated |
| F5.5 `consistent-cross-document-transitions` | C81 | consolidated |
| F6.1 `scroll-entry-exit-effects` | C82 | C63/C58/C62 cover generic/libraries; native patterns + `scrollsnapchange` + scroll-state are the delta — scoped |
| F6.2 `parallax-scroll-effects` | C82 | consolidated; transform-only per C58/Q8 |
| F6.3 `scrollytelling` | C82 | consolidated |
| F6.4 `scroll-progress-indicator` | C82 | consolidated |
| F6.5 `scroll-snap-state-sync` | C82 | consolidated |
| F6.6 `state-aware-sticky-headers` | C82 | consolidated |
| F7.1 `dialog` | C83 | Registry carries shadcn/Radix dialog but no native `<dialog>` rule — clean gap |
| F7.2 `declarative-dialog-popover-control` | C83 | consolidated; `commandfor`/`command` polyfill mandatory |
| F7.3 `light-dismiss-a-dialog` | C83 | consolidated; JS hit-test fallback |
| F7.4 `prevent-page-scroll-under-modal-dialog` | C83 | consolidated; no `@supports` false positive |
| F8.1 `autofill-sign-in-form` | C84 | No form capability in C1–C64/Q1-Q8 — clean gap |
| F8.2 `autofill-highlight-inputs` | C84 | consolidated |
| F8.3 `brand-consistent-forms` | C84 | consolidated; `@supports not` fallback |
| F8.4 `accessible-error-announcement` | C84 | consolidated; complements R7/Q1, no duplicate a11y metric |
| F9.1 `icons` | C85 | C10 fixes `icons.yaml` DNA; C85 adds CSS mask/forced-colors parameterization only — scoped |
| F10.1 `customize-scrollbar-color-and-thickness` | C85 | consolidated; no scrollbar rule existed |
| F10.2 `browser-ui-theming` | C85 | consolidated |
| F10.3 `adapt-scrollbar-to-contrast-preferences` | C85 | consolidated; forced-colors legibility |
| F11.1 `responsive-table` | C86 | No table capability; Q1 only has generic 320px reflow — new capability |
| F11.2 `sortable-table` | C86 | consolidated; progressive enhancement |
| F12.1 `respect-os-text-scale` | C87 | C32/R1/R2/Q1 gate keyboard/focus/reflow but not OS text scale — new capability |
| F12.2 `spatial-navigation` | C87 | consolidated |
| F12.3 `search-hidden-content` | C87 | consolidated |
| F12.4 `single-line-overflow` | C87 | consolidated |
| F13.1 `break-up-long-tasks` | C88 | Q2/C21/R17 bind the budget, not yielding/attribution — new diagnostics capability, budget unchanged |
| F13.2 `identify-inp-causes` | C88 | consolidated; never cites FID (R17) |
| F13.3 `interaction-paint-timing` | C88 | consolidated; mark unverified at Q2 |
| F13.4 `optimize-image-priority` | C88 | consolidated |
| F14.1 `efficient-background-processing` | C88 | Consolidated into C88 (perf), complements C41–C52 rather than duplicating shader pins |
| F15.1 `color` | C73 | Merged with I4; C6/C9 own contrast/presets, not OKLCH gamut or forced-colors tokens — scoped |
| F15.2 `contrast-color` | C73 | consolidated; hard-coded fallback |
| F15.3 `dark-mode` | C74 | Merged with taste row 10 (`color-scheme` piece); no duplicate dark-mode rule issued |
| F16.1 `typography` | C89 | C29/Q3 polish type, no `clamp()`/unitless rule — new capability |
| F16.2 `fluid-scaling` | C78 | Moved to the container-query rule (same capability as F2), not re-issued |
| F16.3 `equal-width-text-lines` | C89 | consolidated |
| F16.4 `improve-text-layout-and-legibility` | C89 | consolidated; deliberate `text-wrap`, not `*` |
| F17.1 `visual-effects` | C90 | C14 owns generative art, C29/Q3 polish; no mask/interpolation recipe — new capability |
| F17.2 `complex-shapes` | C90 | consolidated |
| F17.3 `shaped-cutouts` | C90 | consolidated |
| F17.4 `teaser` | C90 | consolidated; no `-webkit-mask-image` |
| F17.5 `individual-transform-properties` | C90 | consolidated; `@supports not` restates chain |

Net new rule texts: 31. Dropped overlaps: 2 (taste 3 → C8/build; taste 7 → Q1/Q3/Q4/build). Consolidated subsumptions: 43 MWG candidates folded into 14 rules and 3 MWG color/typography candidates folded into C73/C74/C78/C89 — none re-issued verbatim.

## Visual-design source-to-rule map (v3)

| Dated source | Rule ids it produced |
|---|---|
| impeccable — `SKILL.md` v4.11.1, retrieved 2026-11-28 (L10–L13, L30–L39) | C65 |
| impeccable — `SKILL.md` Commands table L41–L76 / skills.sh summary, 2026-11-28 | C66 |
| impeccable — `SKILL.md` Setup L15–L21 + `reference/init.md`, 2026-11-28 | C67 |
| impeccable — `reference/colorize.md`, 2026-11-28 | C73 (with MWG F15) |
| impeccable — commit `9ffd321`, 2026-05-28 [G] | C76 |
| impeccable — `reference/craft-floor.md` "Refuse", 2026-11-28 | C75 (with taste 8) |
| impeccable — `reference/live.md` + Commands L67–L68, 2026-11-28 | C91 |
| impeccable — `SKILL.md` core principle L13 + `craft-floor.md` "Verify", 2026-11-28 | C92 |
| design-taste — V1 `56f8305988da` 2026-05-25; V2 `e96625ecb815` 2026-10-26; S1 2026-11-28 (rows 1, 2, 4, 5, 11, 12) | C68, C69, C70, C71, C72, C95 |
| design-taste — V2 + `critique.md` (row 6), 2026-10-26 | C93 |
| design-taste — V1 + V2 + `tells.md` + `lint.mjs` (row 8), 2026-05-25/2026-10-26 | C75 |
| design-taste — S1 + V1 + V2 (row 9), 2026-11-28 | C94 |
| design-taste — V1 + `colour.md` (row 10), 2026-05-25/2026-10-26 | C74 (with MWG F15.3) |
| MWG — F1 `animate-to-intrinsic-sizes`, `calculate-with-intrinsic-sizes`, 2026-11-28 | C77 |
| MWG — F2 + F16.2, 2026-11-28 | C78 |
| MWG — F3, 2026-11-28 | C79 |
| MWG — F4, 2026-11-28 | C80 |
| MWG — F5, 2026-11-28 | C81 |
| MWG — F6, 2026-11-28 | C82 |
| MWG — F7, 2026-11-28 | C83 |
| MWG — F8, 2026-11-28 | C84 |
| MWG — F9 + F10, 2026-11-28 | C85 |
| MWG — F11, 2026-11-28 | C86 |
| MWG — F12, 2026-11-28 | C87 |
| MWG — F13 + F14, 2026-11-28 | C88 |
| MWG — F15, 2026-11-28 | C73, C74 |
| MWG — F16.1/.3/.4, 2026-11-28 | C89 |
| MWG — F17, 2026-11-28 | C90 |

## Visual-design counts and conflict decisions (v3)

| Item | Count |
|---|---|
| New rules | **37** (C65–C101, contiguous: 31 v3 + 6 v4); 101 canonical C rules total |
| Registry rows | **4 new** (v4) and **4 extended** (3 v3 + iart-ai in v4), 59 total |
| Pins | **5** new rows in the version-pins table |
| Gates | **1** new (Q9; Q1–Q8 unchanged → 9 total); Q8 bar extended in v4 by ID-only C96–C100 reference, no new gate |
| Gaps | **24** in the exhaustive ledger |
| Source candidates reconciled | **77** (8 impeccable + 12 taste + 57 MWG) |
| Dropped overlaps | **2** (taste 3 → C8/build; taste 7 → Q1/Q3/Q4/build) |

- **Brief wins over taste defaults.** C68/C69/C72/C75 carry explicit brief-precedence or brief-tightening language. The four v1/v2 contradictions are resolved in §6 gaps 7–10 using the shipped v2.2 defaults. No taste default is promoted over an authorized brief.
- **No dependency where native CSS suffices.** C77–C90 are native CSS with inline static fallbacks and no library. C73 is native CSS colour; C71 names a package only when the brief identifies that ecosystem. `draw.mjs` and `inspect.mjs` are deferred (gaps 11–12) rather than smuggled in as rules.
- **Visual capability must earn payload.** No new third-party runtime is introduced. Heavy effects remain under C48/C49/C50 and Q2/Q7; every Newly/Limited feature in C77–C90 declares a fallback so its cost is visible. Q9 adds no field-CWV or screen-reader claim.

## Instalanding gap ledger (v5)

Statuses: PROMOTED (new C id), DROPPED (existing rule id named), DEFERRED (build
decision / executable, not a rule), EXCLUDED (contested [C], not covered).
No row is marked covered without a named rule id.

| Candidate | Status | Rule / note | Rationale |
|---|---|---|---|
| C-001 | PROMOTED | C102 | net-new / narrow partial overlap; consolidated into C102 |
| C-002 | PROMOTED | C102 | net-new / narrow partial overlap; consolidated into C102 |
| C-003 | PROMOTED | C102 | net-new / narrow partial overlap; consolidated into C102 |
| C-004 | PROMOTED | C102 | net-new / narrow partial overlap; consolidated into C102 |
| C-005 | PROMOTED | C102 | net-new / narrow partial overlap; consolidated into C102 |
| C-006 | PROMOTED | C103 | net-new / narrow partial overlap; consolidated into C103 |
| C-007 | PROMOTED | C103 | net-new / narrow partial overlap; consolidated into C103 |
| C-008 | PROMOTED | C102 | net-new / narrow partial overlap; consolidated into C102 |
| C-009 | PROMOTED | C104 | net-new / narrow partial overlap; consolidated into C104 |
| C-010 | PROMOTED | C104 | net-new / narrow partial overlap; consolidated into C104 |
| C-011 | PROMOTED | C105 | net-new / narrow partial overlap; consolidated into C105 |
| C-012 | PROMOTED | C106 | net-new / narrow partial overlap; consolidated into C106 |
| C-013 | PROMOTED | C110 | net-new / narrow partial overlap; consolidated into C110 |
| C-014 | PROMOTED | C102 | net-new / narrow partial overlap; consolidated into C102 |
| C-015 | PROMOTED | C105 | net-new / narrow partial overlap; consolidated into C105 |
| C-016 | PROMOTED | C107 | net-new / narrow partial overlap; consolidated into C107 |
| C-017 | PROMOTED | C107 | net-new / narrow partial overlap; consolidated into C107 |
| C-018 | PROMOTED | C108 | net-new / narrow partial overlap; consolidated into C108 |
| C-019 | PROMOTED | C108 | net-new / narrow partial overlap; consolidated into C108 |
| C-020 | PROMOTED | C108 | net-new / narrow partial overlap; consolidated into C108 |
| C-021 | DROPPED | C78 | size type from component container covered by C78 |
| C-022 | PROMOTED | C109 | net-new / narrow partial overlap; consolidated into C109 |
| C-023 | PROMOTED | C109 | net-new / narrow partial overlap; consolidated into C109 |
| C-024 | PROMOTED | C110 | net-new / narrow partial overlap; consolidated into C110 |
| C-025 | PROMOTED | C110 | net-new / narrow partial overlap; consolidated into C110 |
| C-026 | PROMOTED | C110 | net-new / narrow partial overlap; consolidated into C110 |
| C-027 | PROMOTED | C109 | net-new / narrow partial overlap; consolidated into C109 |
| C-028 | PROMOTED | C109 | net-new / narrow partial overlap; consolidated into C109 |
| C-029 | DROPPED | C7 | extract components from real working markup covered by C7 |
| C-030 | PROMOTED | C112 | net-new / narrow partial overlap; consolidated into C112 |
| C-031 | PROMOTED | C112 | net-new / narrow partial overlap; consolidated into C112 |
| C-032 | PROMOTED | C112 | net-new / narrow partial overlap; consolidated into C112 |
| C-033 | PROMOTED | C112 | net-new / narrow partial overlap; consolidated into C112 |
| C-034 | PROMOTED | C107 | net-new / narrow partial overlap; consolidated into C107 |
| C-035 | PROMOTED | C108 | net-new / narrow partial overlap; consolidated into C108 |
| C-036 | PROMOTED | C107 | net-new / narrow partial overlap; consolidated into C107 |
| C-037 | DROPPED | C73, C75 | contrast verification + named bad-combination refuse list already present |
| C-038 | DROPPED | R7, C85 | decorative aria-hidden / meaningful role=img+label covered |
| C-039 | DROPPED | R2, Q1 | focus ring perimeter/contrast bar already specified |
| C-040 | DROPPED | C87 | keep animated-away copy in DOM covered by C87 |
| C-041 | PROMOTED | C113 | net-new / narrow partial overlap; consolidated into C113 |
| C-042 | PROMOTED | C114 | net-new / narrow partial overlap; consolidated into C114 |
| C-043 | PROMOTED | C114 | net-new / narrow partial overlap; consolidated into C114 |
| C-044 | PROMOTED | C112 | net-new / narrow partial overlap; consolidated into C112 |
| C-045 | PROMOTED | C107 | net-new / narrow partial overlap; consolidated into C107 |
| C-046 | DEFERRED | - | build decision: named script id + shared SVG defs block (executable, not a rule) |
| C-047 | PROMOTED | C114 | net-new / narrow partial overlap; consolidated into C114 |
| C-048 | PROMOTED | C114 | net-new / narrow partial overlap; consolidated into C114 |
| C-049 | PROMOTED | C117 | net-new / narrow partial overlap; consolidated into C117 |
| C-050 | PROMOTED | C104 | net-new / narrow partial overlap; consolidated into C104 |
| C-051 | DEFERRED | - | executable: lazy canvas paint, per-frame time-slicing, repaint on resize |
| C-052 | DROPPED | C56, C101 | feature detection + tested fallback already required |
| C-053 | DEFERRED | - | executable: re-run art init on cloned marquee cards |
| C-054 | DEFERRED | - | executable: paired data attributes on swappable elements |
| C-055 | DEFERRED | - | executable: will-change:filter Chrome repaint workaround |
| C-056 | PROMOTED | C113 | net-new / narrow partial overlap; consolidated into C113 |
| C-057 | PROMOTED | C115 | net-new / narrow partial overlap; consolidated into C115 |
| C-058 | DROPPED | C82, C99 | scroll(root) timeline covered by C82/C99 |
| C-059 | PROMOTED | C115 | net-new / narrow partial overlap; consolidated into C115 |
| C-060 | PROMOTED | C115 | net-new / narrow partial overlap; consolidated into C115 |
| C-061 | DROPPED | C89 | text-box trim covered by C89 |
| C-062 | DROPPED | C90 | mask-image cutouts covered by C90 |
| C-063 | DEFERRED | - | build decision: decode Rive to plain data + inlined Canvas runtime |
| C-064 | EXCLUDED | - | contested item 7: frame-rate-independent physics claim self-reported [C], not benchmarked |
| C-065 | PROMOTED | C115 | net-new / narrow partial overlap; consolidated into C115 |
| C-066 | PROMOTED | C111 | net-new / narrow partial overlap; consolidated into C111 |
| C-067 | DEFERRED | - | executable: overwrite:true on retriggerable tweens |
| C-068 | DROPPED | C58 | one progress number / one timeline covered by C58 |
| C-069 | DEFERRED | - | executable: one shared clock for repeated instances |
| C-070 | DEFERRED | - | executable: scroll velocity as additive ambient offset |
| C-071 | PROMOTED | C116 | net-new / narrow partial overlap; consolidated into C116 |
| C-072 | DROPPED | C14 | programmatic/inlined video covered by C14 |
| C-073 | DROPPED | C10, C85 | icon set / standalone icon craft covered |
| C-074 | PROMOTED | C113 | net-new / narrow partial overlap; consolidated into C113 |
| C-075 | DROPPED | C78 | container-query-unit sizing covered by C78 |
| C-076 | DROPPED | C96 | linear() easing stop lists covered by C96 |
| C-077 | PROMOTED | C115 | net-new / narrow partial overlap; consolidated into C115 |
| C-078 | DROPPED | C64 | WAAPI choreography covered by C64 |
| C-079 | DROPPED | C84 | native form validation + aria state covered by C84 |
| C-080 | DROPPED | C30, Q1, Q8 | browser verify / reflow / reduced motion covered |
| C-081 | DROPPED | Q8, C15 | reduced-motion stop/complete covered |
| C-082 | DROPPED | C87, Q5 | reduced-motion finished state covered |
| C-083 | DROPPED | C94, Q9 | fictional entities not shipped as real covered |
| C-084 | PROMOTED | C117 | net-new / narrow partial overlap; consolidated into C117 |
| C-085 | PROMOTED | C117 | net-new / narrow partial overlap; consolidated into C117 |
| C-086 | DROPPED | Q1, C32 | keyboard parity covered |
| C-087 | DROPPED | Q1, C32 | aria state sync covered |
| C-088 | EXCLUDED | - | contested item 5: third-party IP / trademark carve-outs self-reported [C] |
| C-089 | PROMOTED | C102 | net-new / narrow partial overlap; consolidated into C102 |
| C-090 | PROMOTED | C102 | net-new / narrow partial overlap; consolidated into C102 |
| C-091 | PROMOTED | C117 | net-new / narrow partial overlap; consolidated into C117 |
| C-092 | PROMOTED | C102 | net-new / narrow partial overlap; consolidated into C102 |

## Instalanding source-to-rule map (v5)

| Source (pinned commit, 2026-11-28) | New rule ids produced | Dropped / deferred / excluded |
|---|---|---|
| `AGENTS.md` | C102, C103, C104, C112, C113, C117 | C080→C30/Q1/Q8, C083→C94/Q9 (dropped) |
| `README.md` | C102, C104 | C072→C14 (dropped) |
| `index.json` | C102 | — |
| `LICENSE` | C117 | — |
| `pages/*/PROMPT.md` | C113, C114, C115, C117, C104 | C052→C56/C101, C051/C053/C054/C055 deferred |
| `pages/*/README.md` | C102, C112 | — |
| `systems/agentic/README.md` | C105, C107, C108, C110, C112 | C029→C7, C038→R7/C85, C039→R2/Q1, C081→Q8/C15 (dropped) |
| `systems/orrery/README.md` | C109, C107 | — |
| `systems/corvane/README.md` | C107 | — |
| `systems/ostler/README.md` | C108 | C076→C96, C082→C87/Q5 (dropped) |
| `systems/ochre/README.md` | C108 | — |
| `systems/kiln`, `kind-swarm`, `halden` READMEs | C109, C112 | — |
| `systems/fortix`, `footnote`, `thorn`, `murmur` READMEs | C115, C116, C112 | C062→C90, C073→C10/C85, C075→C78, C079→C84 (dropped) |
| `systems/cutcrew`, `cyber-bird`, `linework`, `pasteup`, `arcline`, `kairo` READMEs | — | all dropped to existing gates/rules (C040,C087,C086,C037,C021,C079) |
| `motion/*/README.md`, `motion/*/PROMPT.md`, `motion/*/index.html` | C106, C111, C115 | C058→C82/C99, C061→C89, C068→C58, C064 excluded; C063/C067/C069/C070 deferred |
| `icons/glassmorphism-material/README.md` | — | C073→C10/C85 (dropped) |

## Instalanding counts (v5)

| Item | Count |
|---|---|
| Research candidates reconciled | 92 (C-001–C-092) |
| New rules issued | 16 (C102–C117, contiguous) |
| Candidates promoted (consolidated) | 58 |
| Candidates dropped with existing rule id | 23 |
| Candidates deferred (build decision / executable) | 9 |
| Candidates excluded (contested [C]) | 2 |
| New registry rows | 1 (no command executed) |
| New pin rows | 2 (repo commit + raw prefix) |
| Gate-bar extensions (ID only) | 2 (Q8, Q9) |
| Existing rule texts rewritten | 0 |
