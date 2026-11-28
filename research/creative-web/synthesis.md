# Synthesis / merge plan — SOTA creative-web → god-tier-website

One deduplicated merge plan. Inputs: `threejs-shaders.md` (C41–C50), `generative-craft.md`
(lane-local C1–C8), `motion-gsap.md` (lane-local M1–M10), and the installed
`/home/xlegion/.hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md`
(canonical C1–C40 / R1–R21 / D1–D7 / Q1–Q6, 44-row registry).
All retrieval dates are 2026-11-27. Evidence marks: [E] observed, [I] inference, [G] absent/unverified,
[C] contested. Every install command below is documented-only — nothing was installed or executed.

Merge target: the six-phase spine DISCOVER → DECIDE → DESIGN → BUILD → GATE → SHIP. New rules carry
one phase each; one authoritative line per rule; every other section references rules by ID only.

---

## 1 — New canonical capability rules (C41 onward)

### WebGPU / WebGL / shader lane (from `threejs-shaders.md`, IDs preserved)

- C41 — Default to WebGPU where the visual needs it but keep a WebGL2 fallback; use `WebGPURenderer` from `three/webgpu` with `await renderer.init()`, and keep raw-GLSL `ShaderMaterial`/`onBeforeCompile` work on `@react-three/fiber/legacy`. [BUILD] [E]
- C42 — Author custom materials as a TSL node graph (`colorNode`/`positionNode`/`outputNode` from `three/tsl`) rather than GLSL strings whenever the target renderer is WebGPU, emitting WGSL or GLSL ES 3.00 through the `NodeBuilder` pair. [DESIGN/BUILD] [E]
- C43 — Port GLSL into TSL as `Fn` nodes instead of pasting strings into a node material, because `glslFn` compiles only on WebGL2 and `wgslFn` only on WebGPU, and a GLSL material on a WebGPU canvas renders blank with `onBeforeCompile` never called. [BUILD] [E]
- C44 — Wire the shader tooling chain (`glslangValidator` plus the bundler/checker) before any GPU code is written, inlining only the library functions a shader uses and linting for WebGL1, sine-hash and missing `mainImage` faults. [BUILD] [E]
- C45 — Choose the entry import by renderer (`three/webgpu` → async `WebGPURenderer`, `three` → sync `WebGLRenderer`), passing R3F renderer settings through `renderer={{ ... }}`/`gl={{ ... }}` and reserving `/legacy` for WebGL-only libraries. [BUILD] [E]
- C46 — Use the WebGPU render pipeline for effects (`RenderPipeline`, renamed from `PostProcessing` in r182, with TSL `pass()`/`bloom()`/`tonemap()` nodes and `renderer.compute()`) instead of the WebGL `EffectComposer`; depth-only render targets are supported. [BUILD] [E]
- C47 — Verify shader output with inspectable stages (per-stage debug mode plus a beauty and a debug PNG), a bundler `check` that lints and compiles with `glslangValidator`, and GPU property tests for the library blocks used — never by eyeballing. [GATE] [E]
- C48 — Scope the effect before committing: justify per-pixel work, a real 3D scene or thousands of independent elements before reaching for shaders, and design a semantic progressively-enhanced DOM life for every heavy surface. [DECIDE] [E]
- C49 — Measure before optimizing shaders: profile draw calls, fill rate, shader stalls and per-frame CPU work, apply instancing/batching/LOD, cut critical-path long tasks, and take the compute path only for genuine parallel work. [BUILD/GATE] [E]
- C50 — Gate on the foundation skills and a pinned stable renderer line (r186/lts with `WebGLRenderer` for marketing sites), reserving WebGPU+TSL for effects that need it and pinning the whole version set so every example compiles with no removed API. [DECIDE/BUILD] [E]

### Generative-craft lane (new capabilities only; lane-local C1–C8 remapped)

- C51 — Deploy Canvas 2D as the default universal 2D drawing surface (CPU-bound, no shaders) for the chart/icon/text layer, and upgrade only the heavy compute to a GPU path. [DESIGN/BUILD] [E]
- C52 — Route compute-heavy work (particles, physics, 1M+ data points, image filters) to WebGPU only when `navigator.gpu` is present, falling back to WebGL2 then Canvas 2D when it is absent. [BUILD] [E]
- C53 — Register CSS Paint worklets (`registerPaint`) for backgrounds/borders/masks only behind `@supports (background: paint(id))`, and emit a static fallback for non-Chromium consumers. [DESIGN/BUILD] [E]
- C54 — Escalate SVG animation along the fixed ladder CSS → WAAPI → GSAP → SMIL, using SMIL only for self-contained SVG files loaded through `<img>`, and record timing/easing for every interactive state. [DESIGN/BUILD] [E]
- C55 — Select Lottie/dotLottie for timeline/decorative animation and Rive for interactive/stateful motion, injecting only the chosen runtime and never the authoring toolchain as the surface. [DESIGN] [E]
- C56 — Feature-detect every GPU, paint and worklet claim at runtime and record the detection result in BUILD so the preview and the ship artifact agree. [BUILD] [E]

### Motion / GSAP lane (new capabilities only; lane-local M1–M10 remapped)

- C57 — Register the full GSAP plugin set once (`ScrollTrigger`, `ScrollSmoother`, `Flip`, `SplitText`, `MorphSVG`, `DrawSVG`, `Observer`, `Draggable`) before any `scrollTrigger` option is used. [BUILD] [E]
- C58 — Drive scroll-linked scenes with one `scrollTrigger` per tween/timeline (or one wrapping timeline) using `scrub`/`pin`/`snap`/`toggleActions` rather than scroll listeners, and keep all scrubbed properties on transform and opacity. [BUILD] [E]
- C59 — FLIP every layout change by capturing `Flip.getState()` before the DOM mutation and calling `Flip.from(state, { duration, ease, stagger })` after it (or the native capture-rect → invert-transform → animate-to-zero equivalent), using `absolute: true` for flex/grid reflow. [BUILD/GATE] [E]
- C60 — Use physics-spring feel for interactive feedback (Motion `stiffness: 300–500`, `damping: 30`, `mass: 1`, or GSAP `physics2DPlugin`/`InertiaPlugin`) and never linear `+=` tweens. [DESIGN/BUILD] [E]
- C61 — Use `SplitText`, `MorphSVG` and `DrawSVG` for per-character reveals, shape morphing and line drawing only where they earn a slot, honoring 3.15 deprecations (`yoyoEase` → `easeReverse`). [DESIGN/BUILD] [E]
- C62 — Synchronize the scroll container (`ScrollSmoother`/`Lenis` with `ScrollTrigger.update`) before any pin or scrub, since unsynced scroll is the top reported GSAP scroll-failure cause. [BUILD] [E]
- C63 — Prefer platform motion for cross-view and scroll-timeline effects (`@view-transition { navigation: auto }` plus matching `view-transition-name`, and `animation-timeline: scroll()/view()` with `view-timeline-name`) before reaching for a library. [DESIGN/BUILD] [E]
- C64 — Prefer the native Web Animations API for frame-to-frame motion outside scroll (Motion One's WAAPI core, or `motion/mini` for framework-agnostic use) and animate only transform/opacity for compositor safety. [BUILD] [E]

Net new canonical rules: 24 (C41–C64), each present once above, each with one phase and one source lane.

---

## 2 — New installable registry rows

Rows to append to the Appendix registry. No id below appears in the installed 44-row registry; all
ids from `generative-craft.md` and two of the five from `motion-gsap.md` were dropped as duplicates
(§5). Counts are self-reported [C] and directional only. Install idiom: `npx skills add <id>`.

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

Registry delta: 11 new rows (8 shader/3D, 3 motion), 44 → 55 rows, no duplicate ids. The
`cloudai-x/threejs-skills` umbrella (13 skills, 275.4K total installs) is documented at
https://www.skills.sh/cloudai-x/threejs-skills and pins the r186 checks; `gokayfem/shader-skills`
ships 186 GLSL functions across 20 modules at https://github.com/gokayfem/shader-skills.
Gap [G]: no listed skill targets WebGPU compute/GPGPU, WGSL verification, or WebGPU
`RenderPipeline` post-processing as a dedicated capability.

---

## 3 — New version pins with dates

Point-in-time pins observed 2026-11-27; none duplicates a pin already in the god-tier
"Pinned toolchain" table (shadcn 4.23.1, Tailwind 4.3.5, React 19.3.1, Next 16.4.6, Vite 8.4.0,
TypeScript 7.0.2, React Router 8.5.3, Astro 7.4.13, Radix 1.3.1, MUI 9.6.0, Ant 6.7.2,
Chakra 3.38.0, Headless UI 2.2.10, Primer React 38.47.0). Each row carries its own dated source.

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

Point-in-time caveat: re-check TypeScript 7.x peers, Next integration tags and the browser/OS
ladder before re-pinning; the spec-state rows are contested (§6) and are not binding pins.

---

## 4 — Gate additions Q7 / Q8

Add two measurable gates to the six-gate bar. They execute only in GATE, are named once, and UNVERIFIED
blocks PASS exactly as for Q1–Q6. Neither overlaps an existing gate's metric (§5).

**Q7 — Creative-web GPU & shader integrity (canonical capability C47 gate).** PASS requires all of:
(1) 100% of GPU/paint/worklet features have a runtime capability check recorded in BUILD (C56), with
the detection result identical in preview and ship artifacts; (2) a verified WebGL2/Canvas 2D fallback
rendered at every target viewport for each WebGPU-dependent surface (C41, C52, C53); (3) zero shader
compile or lint errors from `glslangValidator` plus the bundler `check` (C44, C47), with GPU property
tests passing for every library block used; (4) a beauty + debug PNG pair captured per shader stage
and zero blank canvases observed; (5) renderer/version set matches the locked pins exactly — three
r186.1 or r187 and R3F 9.8.2, never v10 alpha as stable (C50); (6) payload delta from the GPU path is
reported against the no-WebGL baseline per the lean rule. Any blank canvas, missing fallback, compile
error or unpinned renderer is a BLOCK.

**Q8 — Motion & interaction fidelity (canonical capability C59 gate).** PASS requires all of:
(1) 100% of interactive states carry timing/easing plus a reduced-motion fallback in the DESIGN.md
motion-intent table (extends Q5's record requirement with observed fallback behavior); (2) zero
long tasks > 50 ms on the critical path during any scrub/pin/smooth-scroll sequence and zero
non-compositor property animations (`top`/`left`/`width`/`height`) in a scrub (C58, C64); (3)
compositor-only transform/opacity motion verified for every animated element; (4) every long
animation (> 5 s) carries a visible pause/stop/hide control; (5) zero unsynced scroll triggers where
smooth scroll is active (C62); (6) the award-rubric predicted score was computed at DECIDE with no
axis < 6.0 and the built-to binding constraint is recorded. Any layout-thrash scrub, missing
pause control or unsynced trigger is a REVISE; any long task on the critical path is a BLOCK.

---

## 5 — Overlaps with existing C1–C40 / R1–R21 (NOT duplicated)

These research claims were already covered by the installed skill and were deliberately **not**
turned into new rules, gate rows or registry rows.

| Research claim | Existing rule(s) | Merge decision |
|---|---|---|
| `generative-craft` gC1: emit generative-art code, never a slop pass, with no-JS fallback | C14 (generative art/shaders), C2 (anti-slop), R7 (no-JS fallback), Operating law 1 (never template code) | Not duplicated; dropped as new rule |
| `generative-craft` gC7: score against Awwwards/CSSDA before building | C31 (score on published axes, name constraint), Q6 (award-bar score) | Not duplicated; scoring mechanic already canonical. Pre-build timing is a phase note, not a new rule |
| `generative-craft` gC3 feature-detect claim | C41 (WebGPU fallback), C56 | Kept once as C56 (BUILD-record requirement only); detection implied by fallback not re-asserted |
| `generative-craft` gC5 SVG ladder (platform-first portion) | M7/M8 → C63/C64 (platform before library), C10 (SVG icon DNA) | Kept once as C54 for the SVG-specific escalation order only |
| `motion-gsap` M5 text/SVG (general craft portion) | C15 (motion craft), C54 (SVG ladder) | Kept once as C61 for GSAP plugin specifics only |
| `motion-gsap` M8 WAAPI (general portion) | C63 (platform-first), gC5 → C54 | Kept once as C64 for footprint + transform/opacity rule only |
| `motion-gsap` M9: gate every animation behind `prefers-reduced-motion` | R1, R2, R4, C15, Q5 | Not duplicated; dropped as new rule |
| `motion-gsap` M10: bound motion to the performance budget | Q2, C21, R17 (INP, budgets veto features) | Not duplicated; dropped as new rule |
| `motion-gsap` R1–R8 reduced-motion/a11y rules | R1, R2, R7, C15, Q1, Q5 | Not duplicated; dropped as new rules |
| `generative-craft` performance section (INP/LCP/CLS, 60 fps, mobile gating, reduced motion) | Q2, R17, R7, Q5 | Not duplicated; only GPU-specific metrics retained in C49/Q7 |
| `generative-craft` accessibility section (WCAG 2.2 AA, nine additions, 24×24, no colour-only) | R1, R2, Q1 | Not duplicated; dropped |
| `threejs-shaders` C48 WebGL-cost justification | C14 (shaders), C2/C29 ethos, R7 (progressive enhancement) | Kept once as C48 for the cost-justification + designed no-WebGL life only |
| `threejs-shaders` C49 optimization metrics | C21, R17, Q2 | Kept once as C49 for GPU-specific metrics only |
| `threejs-shaders` C50 foundation-skills pinning | D7 (pin React, check peers), C20 (current platform docs) | Kept once as C50 for renderer-line pinning only |
| `generative-craft` skill ids (anthropics canvas-design, web-artifacts-builder, leonxlnx taste, pbakaus impeccable/polish, vercel web-design-guidelines, emilkowalski, p5js, modern-web-guidance) | Existing registry rows | Not duplicated; no new registry rows from this file |
| `motion-gsap` skill ids emilkowalski/skill@emil-design-eng, vercel-labs/agent-skills@web-design-guidelines | Existing registry rows | Not duplicated; no new registry rows for these two |
| Install idiom `npx skills add` / `hermes skills install` / `omh install --full` | Appendix registry preamble | Not duplicated; inherited verbatim |
| Q7/Q8 metric surfaces vs Q1/Q2/Q5/Q6 | Q1 a11y, Q2 generic perf, Q5 motion craft, Q6 award score | No metric overlap: Q7 measures shader/GPU integrity; Q8 measures motion-sync and compositor behavior, not Q2's CWV or Q5's table-record check |

---

## 6 — Contested claims excluded from binding decisions

Every item below is [C] and must not be asserted as settled. They are excluded from rules C41–C64,
the registry, the pins, and Q7/Q8 verdicts.

**From `threejs-shaders.md`**
- Install counts self-reported (cloudai-x threejs-shaders: 24.5K skills.sh / 25.7K creator / 22.7K aggregator) — direction of travel only, not ground truth.
- Safari WebGPU default-on conflict: caniuse lists 26–27.2 as partial/disabled by default while gpuweb lists 26 default-on for macOS/iOS/visionOS 26 — require secure-context + OS check; never assume "Safari 26 = usable".
- "WebGPU production-ready" (gameforge r171 vs three.js docs' stable-only-with-fallback and r184 compat layer) — "WebGPU first" is a direction, not a guarantee.
- R3F v10 release status: v10.0.0-alpha.6 (2026-10-11) is alpha, first beta date unstated — do not pin v10 as stable.
- `PCFSoftShadowMap` removed in r186 (warns → `PCFShadowMap`) — a documented breaking change requiring migration, not a settled safe API.
- Pre-2024 FID baselines — obsolete since March 2024; INP only (already R17).

**From `generative-craft.md`**
- WebGPU ~70% global coverage and 15–30× compute gains — multiplier varies by benchmark (blur 9.3×, 1M points 60 fps, particles ~5×, matmul 7.5×, ML 3.7×); never cite one fixed number.
- WebGPU v2 (Q1 2026: subgroup ops, bindless resources, multi-draw indirect) — draft, not production-shaping.
- "WebGPU is the default graphics layer" for Three.js — migration underway, WebGL2 remains the floor.
- Universal Lottie-vs-Rive winner — none; choice is workload-shaped. dotLottie 2.0 state machines are a player-layer addition, not a native Rive equivalent.
- Mixing Awwwards weights (40/30/20/10) with CSSDA weights (40/30/20 or UI 40/UX 30/Innovation 30) — different bodies; never one rubric.
- "WebGL is dead" — WebGL2 is still the compatibility floor; SMIL was deprecated then un-deprecated and remains supported, with attribute animation as its unique edge.
- Runtime totals (Rive ~80–100 KB vs Lottie ~130–150 KB) — direction, not hard budgets.
- Spec-state conflict: threejs lane cites a W3C CR draft dated 2026-09-15 while the generative lane cites CRD 2026-01-29 and WGSL CRD 2026-11-26 — conflicting spec-state claims; excluded from binding pins.

**From `motion-gsap.md`**
- GSAP "100% free" — plugins are free for commercial use since 3.13 (2025-04-29), but the gsap.com Standard License still has Permitted/Prohibited Uses; do not assert free-forever without the license text.
- Cross-document View Transitions cross-browser — Chrome/Edge 126+ and Safari 18.2+ ship them; Firefox has NOT shipped them (same-document only) as of 2026-11-27.
- "Scroll-driven animations reached Baseline / work for every user" — Firefox 159 enabled by default but global support ~82–90%; fallback required.
- Motion's `layout`/`layoutId` "unmatched" — blog opinion; verify by A/B build, not fact.
- "Motion One vs Framer Motion, which is better?" — the two merged into `motion` 11.11.12 in 2025; comparison is a category error for new projects.
- "Scroll-only animation is a performance guarantee" — ~40% of mobile pages had jank-prone scroll animation; compositor-only applies only to transform/opacity.
- 2026 award stats and trend percentages — self-reported judging artifacts, direction only (already R18/R19/R20).

**Still open [G]:** no skills.sh skill for WebGPU compute/GPGPU, WGSL verification, or WebGPU
`RenderPipeline` post-processing; no WebGPU WGSL verifier ships with any listed skill; install counts
must be re-verified at skills.sh before any ship-time "counts" claim; pin set must be re-pulled before
republishing.

HANDOFF: draft complete — 24 new rules C41–C64, 11 new registry rows, 35 new dated pins, Q7/Q8, 18 overlap rows, and all contested claims excluded; verification command results recorded in the handoff file.
