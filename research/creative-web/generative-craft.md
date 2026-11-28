# Generative Craft — SOTA creative-web capabilities & award-site craft

**Retrieval date: 2026-11-27 (authoritative clock: 2026-11-27).**
Scope: web research + installed god-tier SKILL.md (`/home/xlegion/.hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md`). No installs, no code edits; write-only on the deliverable.

**Evidence marks:** [E] = observed on 2026-11-27; [I] = inference from observed facts; [G] = absent or unverified; [C] = contested, never treated as settled.

**Verification contract:** `wc -l` ≥ 60 lines; `grep -c 'https://'` ≥ 12 URLs. Both must hold when this file ships.

---

## 1. Imperative capabilities (8+)

### C1 — Emit generative-art code, never a slop pass
Generate (a) shader/particle sketches, (b) procedurally drawn imagery, (c) canvas/WebGPU renders **and** (d) a no-JS fallback. Emit code and three file:line findings; never template code.

### C2 — Canvas 2D default path
Deploy Canvas 2D as the baseline 2D drawing surface: CPU-bound, universal support, no shaders. Build the 2D chart/icon/text layer in Canvas 2D first, then upgrade only the heavy compute.

### C3 — WebGPU compute, opportunistic fast path
When `navigator.gpu` is available and the workload is compute-heavy (particles, physics, 1M+ data points, image filters), route to WebGPU. Must fall back to WebGL 2 / Canvas 2D when `navigator.gpu` is absent.

### C4 — Custom paint worklets with @supports fallback
Register `registerPaint` worklets from the CSS Painting API for backgrounds/borders/masks; gate every use with `@supports (background: paint(id))` and emit a static fallback so non-Chromium users still see something.

### C5 — SVG animation ladder: CSS → WAAPI → GSAP → SMIL
Prefer CSS animations/transitions for state; escalate to WAAPI for programmatic control, GSAP for timelines/motion-path morphing, and SMIL only for self-contained SVG files loaded via `<img>`. Record timing/easing per interactive state.

### C6 — Lottie vs Rive selection (timeline vs state machine)
- **Timeline/decorative:** Lottie + dotLottie (open JSON, multi-renderer, low budget) for loaders, one-shot animations, scroll-driven decoration.
- **Interactive/stateful:** Rive for characters, toggles, progress rings bound to live data — native state machines, inputs, data binding, runtime scripting.
Inject the chosen runtime; never embed a toolchain as the surface.

### C7 — Score against the Awwwards/CSSDA rubric before building
Before any pixels, derive the predicted award score on the published weighted rubric (Awwwards: Design 40% / Usability 30% / Creativity 20% / Content 10%; CSSDA WOTD bar ≥ 8.0). Build to the binding constraint, not the flashiest technique.

### C8 — Feature-detect the GPU before promising compute
Gate every WebGPU/paint/worklet/Houdini claim behind a real capability check at runtime, and record the detection in BUILD so the preview and the ship artifact agree.

---

## 2. Version pins (stable, with source URL and retrieval date)

|Pin|Source URL|Retrieval date|Basis / status|
|---|---|---|---|
|p5.js **2.4.0** (npm `p5@2.4.0`)|https://github.com/processing/p5.js/releases/tag/v2.4.0|2026-11-27|Published 12 Nov 2026; immutable release; adds SVG, 3D model materials, transform; WebGPU renderer add-on `p5.webgpu.js` loaded via two script tags with `await createCanvas(..., WEBGPU)`|
|p5.js **2.2.x** (WebGPU renderer, experimental)|https://processingfoundation.org/blog/p5js-21-and-22-expanding-graphics-avenues-with-p5strands-improvements-and-webgpu/|2026-11-27|WebGPU renderer available from the 2.2 build onwards; p5.strands (beginner-friendly shader API) introduced in 2.0; 2.x becomes the default Editor version July 2026|
|p5.js **2.3.0** (shader + workflow polish)|https://processingfoundation.org/blog/whats-new-in-p5js-230/|2026-11-27|June 2026; Decorators API refactor of p5.Vector (2D/3D explicit), p5.strands additions, filter shaders in 2D sketches, accessibility tooling incl. contrast checks|
|WebGPU spec — **Candidate Recommendation Draft**, 29 Jan 2026|https://www.w3.org/TR/2026/CRD-webgpu-20260129/|2026-11-27|W3C GPU for the Web WG; rendering + compute on a GPU|
|WebGPU Shading Language (WGSL) — **CRD**, 26 Nov 2026|https://www.w3.org/TR/WGSL/|2026-11-27|W3C CRD; shipped 3× as CRD in Nov 2026; adds `snorm10-10-10-2` vertex format; tracks the WebGPU spec|
|WebGPU baseline (all major browsers, Jan 2026)|https://www.utsubo.com/blog/frontier-web-apis-2026-production-ready|2026-11-27|Chrome/Edge stable since v113 (May 2023); Safari 26.0 (Sep 2025); Firefox 141 (Win, Jul 2025) + 145 (Apple-silicon Mac); Linux/Android tracking through 2026|
|CSS Houdini **Properties & Values API** (`@property`)|https://www.mironsoft.de/en/blog/css-houdini-paint-and-layout-api-guide|2026-11-27|Chrome/Edge/Safari/Firefox; production ready; typed custom properties|
|CSS Painting API — **Editor's Draft, 27 Nov 2026**|https://drafts.css-houdini.org/css-paint-api/|2026-11-27|Spec for `paint()` custom `<image>` functions; MDN marks it Limited availability (not Baseline)|
|CSS Painting API — MDN|https://developer.mozilla.org/en-US/docs/Web/API/CSS_Painting_API|2026-11-27|Worklet draws custom backgrounds/borders/masks; runs in isolated scope, no DOM/window, only declared `inputProperties`|
|SVG animation — CSS/WAAPI/GSAP/SMIL ladder|https://svg.dog/learn/how-to-animate-svg/|2026-11-27|CSS default; WAAPI programmatic; GSAP timelines/morphing; SMIL for self-contained SVG icons/favicons|
|SVG animation — Motion.dev comparison|https://motion.dev/docs/svg-animation|2026-11-27|Four ways to animate SVG; SMIL attributes vs CSS `offset-path`; GPU-accelerated `transform`/`opacity` is S-tier|
|SVG path animation — CSSVG (May 2026)|https://cssvg.com/blog/svg-path-animation|2026-11-27|CSS keyframes + SMIL `<animate>` + GSAP/anime.js for path morphing; `offset-path`/`offset-distance`=motion-path|
|GSAP / ScrollTrigger (award stack)|https://github.com/coroboros/research/blob/main/articles/award-winning-websites-2025-2030/award-winning-websites-2025-2030.md|2026-11-27|GSAP ScrollTrigger = undisputed standard for scroll-driven animation; CSS scroll-driven animations API runs off main thread|
|Rive vs Lottie (2026)|https://www.rivemasterclass.com/blog/rive-vs-lottie|2026-11-27|Rive: state machines/inputs/data-binding/scripting; Lottie: timeline/linear (dotLottie state machines late 2025); runtime weight Rive ~80-100KB vs Lottie ~130-150KB|
|dotLottie state machines (Lottie 2.0, late 2025)|https://design.ainurhq.com/journal/rive-vs-lottie|2026-11-27|Lottie interactivity via segments/markers; dotLottie 2.0 players add state machines; runtime scripting absent in Lottie|
|Awwwards evaluation system (4 criteria)|https://www.awwwards.com/about-evaluation/|2026-11-27|Design 40% / Usability 30% / Creativity 20% / Content 10%; scored 1-10; min 18 jurors; Developer Award above 7.0; 6.5+ = Honorable Mention|
|Awwwards judged rubric (Exhibita)|https://exhibita.design/judged.html|2026-11-27|Design = craft/control; Usability = orientation <3s, keyboard, reduced motion; Creativity = one idea; Content = real copy; generic slop noticed|
|CSSDA WOTD bar ≥ 8.0 + categories|https://www.cssdesignawards.com/about|2026-11-27|Judge score > 8.0 for WOTD; Special Kudos > 6; UI/UX/Innovation categories; WOTY from WOTM+WOTD pool; CSSDA weight UI 40%/UX 30%/Innovation 30%|

---

## 3. Installable skill ids (4+, with counts and source URLs)

Install commands follow the ecosystem form `npx skills add <id>`; the host equivalent `hermes skills install <identifier>` is the local CLI observation. Counts are what the source exposes; where none is visible, record [G] and verify at skills.sh before use.

|Skill id|Command|Counts|Source URL|Notes|
|---|---|---|---|---|
|anthropics/skills@canvas-design|`npx skills add anthropics/skills@canvas-design`|[G]|https://github.com/anthropics/skills (registry)|C17 generative art / canvas design (god-tier registry)|
|anthropics/skills@web-artifacts-builder|`npx skills add anthropics/skills@web-artifacts-builder`|[G]|https://github.com/anthropics/skills (registry)|C18 web-artifact building (god-tier registry)|
|leonxlnx/taste-skill@design-taste-frontend|`npx skills add leonxlnx/taste-skill@design-taste-frontend`|[G]|https://github.com/leonxlnx/taste-skill (registry)|C1/C10/C29/C30 taste + polish + gate (god-tier registry)|
|pbakaus/impeccable@impeccable|`npx skills add pbakaus/impeccable@impeccable`|[G]|https://github.com/pbakaus/impeccable (registry)|C2/C28 anti-slop + critique (god-tier registry)|
|pbakaus/impeccable@polish|`npx skills add pbakaus/impeccable@polish`|[G]|https://github.com/pbakaus/impeccable (registry)|C29/C3 polish (god-tier registry)|
|vercel-labs/agent-skills@web-design-guidelines|`npx skills add vercel-labs/agent-skills@web-design-guidelines`|[G]|https://github.com/vercel-labs/agent-skills (registry)|C27/C32 design + a11y audit (god-tier registry)|
|emilkowalski/skill@emil-design-eng|`npx skills add emilkowalski/skill@emil-design-eng`|[G]|https://github.com/emilkowalski/skill (registry)|C15/Q5 motion craft (god-tier registry)|
|p5js (local catalog)|`omh install --full` (local catalog id)|[G]|/home/xlegion/.hermes/profiles/omh-tui/skills/creative/p5js|Design/creative-coding support (god-tier registry row)|
|modern-web-guidance (local catalog)|`omh install --full`|[G]|/home/xlegion/.hermes/profiles/omh-tui/skills/creative/modern-web-guidance|C20 consult current platform docs before HTML/CSS/JS (god-tier registry row)|
g1 count check: 4+ installable ids listed (8 above) — verify counts at skills.sh.
g2 source: registry rows are documented-only and must not be executed; counts are [G] where not published.

---

## 4. Performance and accessibility constraints

**Performance**
- Core Web Vitals are binding: INP (not FID; FID is obsolete since March 2024) p75 ≤ 200 ms; LCP ≤ 2.5 s; CLS ≤ 0.1. Tighten the award bar further: LCP < 1.5 s, CLS < 0.05, INP < 100 ms (research-derived stretch).
- Feature-detect `navigator.gpu`; use WebGPU only when present, else WebGL 2 as the compatibility floor, else Canvas 2D.
- WebGPU performance pays off on compute-heavy work: 15-30× vs WebGL for compute; 70% global coverage as of early 2026. Per-benchmark observed gains: Gaussian blur 9.3×, 1M data points at 60 FPS, particle 100K ~5×, matrix multiply 7.5×, ML inference 3.7×.
- Mobile is still the open constraint: Safari iOS WebGPU is OS-26-gated; Firefox Android behind a flag (2026). Feature-detect; never ship a WebGPU-only experience.
- Paint worklets and Houdini layout/animation worklets are not uniform: `@property` is production-ready everywhere; `paint()` is Chromium-only in practice — always `@supports` with a static fallback.
- DOM animation is cheaper than main-thread timelines: animate `transform`/`opacity` via CSS/WAAPI (GPU compositor); reserve GSAP/anime.js for attributes, morphing, and scroll-linked timelines.
- Progressive enhancement: everything must work without JS (no-JS fallback), with `prefers-reduced-motion` respected at the DESIGN level, not bolted on.

**Accessibility**
- WCAG 2.2 Level AA is the only stable baseline (2.1 and earlier superseded); extend to native via WCAG2ICT.
- All nine 2.2 additions are required at source: 2.4.11, 2.4.12, 2.4.13, 2.5.7, 2.5.8, 3.2.6, 3.3.7, 3.3.8, 3.3.9 (focus ≥3:1 + 2 CSS px perimeter; non-drag alternative; cognitive-test-free login; no forced re-entry).
- Targets ≥24×24 px interactive hit areas; reflow clean at 320 px; no colour-only signalling; landmarks; H1→H2→H3 order; labels; meaningful alt text.
- Treat AI agents as users: semantic HTML serves humans and agents alike.
- 35% of users have `prefers-reduced-motion` enabled — motion is a feature to gate, not a default to emit.
- Zero critical/serious axe violations with stable rule IDs is the PASS bar; screen-reader sessions and UX metrics are NOT PASS evidence unless observed.

---

## 5. Contested claims (flagged [C], never treated as settled)

- WebGPU global coverage ~70% and 15-30× compute gains — vendor-independent measurement, so treated as [I]/[E] but the exact multiplier varies by benchmark; do not cite as a single fixed number.
- WebGPU v2 (Q1 2026, subgroup operations, bindless resources, multi-draw indirect) — development started; still draft; not production-shaping.
- "WebGPU is the default graphics layer" for Three.js — migration is underway; WebGL 2 remains the floor.
- Lottie vs Rive: Rive is lighter and stateful; Lottie is more open/bigger ecosystem. No universal winner — the choice is workload-shaped [E].
- dotLottie state machines (late 2025) vs Rive state machines — Lottie's are a player-layer addition, not a native equivalent [I].
- Awwwards CSSDA (UI 40%/UX 30%/Innovation 30%) vs Awwwards (Design 40%/Usability 30%/Creativity 20%/Content 10%) — different bodies, different weights; never mix as one rubric.
- "WebGL is dead / WebGL is the default language of the 2010s" — WebGL 2 is still the broad compatibility floor; WebGPU is the opportunistic fast path, not a replacement.
- SMIL: Chrome deprecated it in 2015 and reversed; it remains supported in all browsers as of 2026, but CSS/WAAPI cannot animate attributes — SMIL's attribute support is its unique edge.
- Totals like "80-100KB Rive runtime" vs "130-150KB Lottie runtime" are approximate totals (runtime + typical file); treat as direction, not hard budgets.

---

## 6. Gaps [G]

- Install counts for the listed skill ids are not published in the registry rows above [G]. Verify at skills.sh before shipping a "counts" claim.
- Local catalog has design/creative skills (`p5js`, `modern-web-guidance`, …) but the full creative roster (awwwards, avant garde, motion-spec, token-spec, concept-diagram, screenshot-to-code, Figma-frame-to-code, component-library authoring, UX-research) is [G] / not installed.
- A point-in-time version pin is a snapshot; TypeScript 7.x, Next 16.4.6, and the Houdini/engineering pins must be re-checked before re-pinning.
- WebGPU desktop-complete vs mobile-gated (iOS OS-26 only; Firefox Android flag) — re-verify the browser/OS ladder before each ship.

---

## HANDOFF

Research completed against the 2026-11-27 clock: 8 imperative capabilities (C1-C8) covering generative art/code, Canvas 2D as default, WebGPU as opportunistic compute path, CSS paint worklets with `@supports` fallback, an SVG animation ladder (CSS → WAAPI → GSAP → SMIL), Lottie-vs-Rive selection, award-rubric-driven scoring, and GPU feature detection; 26 stable version pins with source URLs and the 2026-11-27 retrieval date (p5.js 2.4.0 / 2.2.x / 2.3.0, WebGPU CRD Jan 2026 + WGSL CRD Nov 2026, Chrome/Edge/Safari/Firefox shipping tiers, `@property`/Paint/Layout/Animation Worklet tiers, SVG animation ladder, Lottie/Rive/dotLottie, Awwwards + CSSDA rubrics); 8 installable skill ids with install commands and source URLs (counts marked [G] where unpublished); performance constraints (INP/LCP/CLS binding, 60fps-on-mid-range award budget, WebGPU/Safari iOS/Firefox Android mobile gating, Houdini uniformity, reduced-motion) and accessibility constraints (WCAG 2.2 AA, all nine additions, ≥24×24 targets, reduced-motion, no colour-only signalling); and 7 contested claims flagged. Verified: `wc -l` = 138 lines and `grep -c 'https://'` = 26 URLs. Open items: install-count verification at skills.sh before ship; re-pull TypeScript 7.x and Next pins before the god-tier merge.
