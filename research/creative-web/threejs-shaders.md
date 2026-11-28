# three.js / WebGL / WebGPU / shader tooling — SOTA creative-web research (2026-11-27)

- Purpose: research the latest state of the art for a website-builder skill covering Three.js, React
  Three Fiber, WebGL/WebGPU, GLSL shaders and shader tooling, then produce capable, pinned, installable
  guidance. No installs are performed (documented-only commands only).
- Retrieval date: **2026-11-27**. Evidence marks: **[E]** = observed fact on that date
  (with source URL); **[I]** = inference from observed facts; **[G]** = absent or unverified.
- Scope (SCOPE): the web (skills.sh ecosystem, three.js/docs, pmndrs, GPUWeb, caniuse) and the
  local `god-tier-website` skill. Only the deliverable file is written here.

---

## 1. Imperative capabilities for a website-builder skill

The following are **commands/decisions**, not template code. Each is binding for any build that uses
WebGL/WebGPU/shaders; a failure mode blocks the handoff rather than degrading it.

- **C41 — Default to WebGPU where the visual needs it, with a WebGL2 fallback.** Use
  `new THREE.WebGPURenderer()` from `three/webgpu` with `await renderer.init()`; where WebGPU is
  unavailable the same scene API renders via a WebGL2 backend. If the effect needs raw GLSL
  (ShaderMaterial/onBeforeCompile), keep the canvas on `@react-three/fiber/legacy`. [E: threejs.org docs
  WebGPURenderer; R3F v10 alpha.6 migration; cloudai-x threejs-shaders "WebGLRenderer vs WebGPURenderer"]
- **C42 — Author custom materials with TSL (node graph), not GLSL strings, when targeting WebGPU.** Build
  `colorNode`/`positionNode`/`outputNode` from `three/tsl` imports; emit WGSL for WebGPU and GLSL ES 3.00
  for WebGL2 via the `NodeBuilder` pair (`WGSLNodeBuilder`, `GLSLNodeBuilder`). [E: threejs.org/docs TSL;
  threejs.org/tsl r187 TSL Guide; r187 release notes "make three/tsl tree-shakeable"]
- **C43 — Port GLSL to TSL with the skill's porting rules, never paste strings into a node material.**
  `glslFn` compiles only on the WebGL2 backend and `wgslFn` only on WebGPU, so neither is portable; rewrite
  functions as `Fn` nodes. A GLSL material on a WebGPU canvas renders blank and `onBeforeCompile` is never
  called — switch to `/legacy` or port. [E: cloudai-x/pabeledp threejs-shaders porting section; R3F v10
  alpha.6 breaking changes "silent: GLSL material on WebGPU canvas renders blank"]
- **C44 — Wire the shader tooling chain before writing GPU code.** Install `glslangValidator`
  (`brew install glslang` / `apt install glslang-tools`) for compile checks; use the bundler to inline
  exactly the library functions a shader uses, and the checker for WebGL1/sine-hash/Missing mainImage
  errors. [E: gokayfem/shader-skills README; gokayfem shader-skills repo]
- **C45 — Choose the entry import by renderer.** `three/webgpu` → `WebGPURenderer` (async init);
  `three` → `WebGLRenderer` (sync). On R3F, the default `<Canvas>` renders with WebGPU in v10 alpha
  (WebGL2 fallback); glide settings into `renderer={{ ... }}`/`gl={{ ... }}`; use `/legacy` for
  WebGL-only libraries. [E: threejs.org/docs WebGPURenderer; R3F v10 migration guide; r3f.docs.pmnd.rs
  `api/canvas`]
- **C46 — Use the WebGPU render pipeline for effects, not the WebGL composer.** `RenderPipeline`
  (renamed from `PostProcessing` in r182) with TSL node passes (`pass()`, `bloom()`, `tonemap()`) replaces
  `EffectComposer`; `renderer.compute()` runs compute shaders; depth-only render targets are supported. [E:
  threejs.org docs; what's new fyi r182-r187; rtuoeta WebGPU/TSL comparison table]
- **C47 — Verify shader output with debug views, not eyeballs.** Route the task to inspectable stages
  (debug mode per stage, render a beauty + debug PNG), run the bundler `check` (lint + compile with
  glslangValidator), and run the GPU property tests for the library blocks used. [E: gokayfem/shader-skills
  workflow steps 5-6; gokayfem repo tests/]
- **C48 — Scope the effect: WebGL is a cost, not a credential.** Justify per-pixel work, a real 3D scene,
  or thousands of independent elements before reaching for shaders; every heavy surface needs a designed
  life without WebGL (semantic fallback, progressively enhanced DOM). [E: emmraan/agent-skills
  creative-webgl-shaders principle; god-tier SKILL.md C2/C29 ethos]
- **C49 — Measure before optimizing shaders.** Profile draw calls, fill rate, shader stalls and CPU work
  per frame; use instancing/batching/LOD for many objects; cut long tasks on the critical path; run the
  WebGPU compute path only for genuine parallel work. [E: cloudai-x threejs-performance; R3F v10 fixed
  physics timestep; three.js r186 `compileComputeAsync()`]
- **C50 — Gate on the foundation skills, not the shiny renderer.** Render with WebGLRenderer on the
  stable r186/lts line for marketing sites; reserve WebGPU+TSL for effects that need it; pin the version
  set so every example compiles and no removed API is used. [E: cloudai-x threejs-skills "targets three.js
  r186" + checks against three@0.186.1, @react-three/fiber@9.8.2, @react-three/drei@10.7.9]

---

## 2. Stable version pins (source URL + retrieval date)

| Component | Pin | Basis / source URL |
|---|---|---|
| three.js | r187.0 / `three@0.187.0` (latest, 2026-10-30); r186.1 patch (2026-09-24) is the stable target used by skills | https://www.utsubo.com/blog/threejs-2026-what-changed ; https://www.skills.sh/emiliodominguez/threejs-skills/threejs-shaders |
| @react-three/fiber | 9.8.2 (latest stable; v10 alpha only) | https://github.com/pmndrs/react-three-fiber/releases (v9.8.2) |
| @react-three/drei | 10.7.9 | https://agentgid.com/skills/cloudai-x/threejs-skills/ |
| @react-three/tsl | alpha (v10) | https://r3f.docs.pmnd.rs/next/webgpu/overview |
| React | 19.3.x (R3F v10 alpha needs `>=19.0 <19.4`); do not plan React 20 | https://r3f.docs.pmnd.rs/next/migration/v10 |
| WebGPU (browser) | Chrome 113+ (default on), Edge 113+, Firefox 141+ (Windows), Safari 26+ (macOS 26/iOS 26/visionOS 26 default on) | https://caniuse.com/webgpu ; https://github.com/gpuweb/gpuweb/wiki/Implementation-Status |
| TSL | r187 as the guides' version (`threejs.org/tsl` shows r187) | https://threejs.org/tsl |
| glslangValidator | latest via `brew install glslang` / `apt install glslang-tools` | https://github.com/gokayfem/shader-skills |

Retrieval date for every pin: **2026-11-27**. These pins are point-in-time observations; re-check peers
before re-pin (per god-tier carry-forward gap D7). No install was executed.

---

## 3. Installable skills registry (skills.sh)

All commands documented-only (never executed):

| Installable skill id | Install counts (observed) | Source URL |
|---|---|---|
| cloudai-x/threejs-skills/threejs-shaders | 24.5K (skills.sh skill page); 22.7K–25.7K reported across aggregators — self-reported, see §7 | https://www.skills.sh/cloudai-x/threejs-skills/threejs-shaders |
| emiliodominguez/threejs-skills/threejs-shaders | 34 | https://www.skills.sh/emiliodominguez/threejs-skills/threejs-shaders |
| gokayfem/shader-skills/shader-art-coding | 188 | https://www.skills.sh/gokayfem/shader-skills/shader-art-coding |
| iart-ai/webgl-animation-skills/shader-glsl | 2.7K | https://www.skills.sh/iart-ai/webgl-animation-skills/shader-glsl |
| openmontageinc/openmontage/threejs-shaders | 1.8K | https://www.skills.sh/openmontageinc/openmontage/threejs-shaders |
| keejkrej/threejs-skills/threejs-shaders | 4 | https://www.skills.sh/keejkrej/threejs-skills/threejs-shaders |
| adamperlis/awwwards-motion/motion | 1 | https://www.skills.sh/adamperlis/awwwards-motion/motion |
| emmraan/agent-skills/creative-webgl-shaders | 5 (skills.sh); 15 on creator page | https://www.skills.sh/emmraan/agent-skills/creative-webgl-shaders |

Install idiom: `npx skills add <owner>/<repo> --skill <skill>` (skills.sh ecosystem form; god-tier's
registry documents host-equivalent `hermes skills install <identifier>` observed in local CLI help [E]).
Example per skill:

- `cloudai-x/threejs-skills` — 13 skills, 275.4K total installs; each skill pins r186 with a WebGPU+TSL
  section, Quick Start, Common Mistakes; checks against three@0.186.1, @react-three/fiber@9.8.2,
  @react-three/drei@10.7.9. https://www.skills.sh/cloudai-x/threejs-skills [E]
- `emiliodominguez/threejs-skills` — 1 skill `threejs-shaders`, targets three.js r186, R3F 9, drei 10;
  covers models, scroll, physics, splats, WebXR, model-viewer, assets, model-generate, img2threejs,
  foundations (shaders, postprocessing, performance, R3F). https://www.skills.sh/emiliodominguez/threejs-skills/threejs-shaders [E]
- `gokayfem/shader-skills/shader-art-coding` — 186 GLSL functions across 20 modules, 27 Shadertoy/WebGL2
  studies, 2 WebGPU worlds, bundler + checker; lint+drift + glslang compile + GPU property tests + renders
  in CI. https://www.skills.sh/gokayfem/shader-skills/shader-art-coding [E]
- `iart-ai/webgl-animation-skills/shader-glsl` — fragment-shader skeleton for generative motion,
  gradients, transitions, post-processing; 2.7K installs. https://www.skills.sh/iart-ai/webgl-animation-skills/shader-glsl [E]

Verification: this registry is the source-side list for the deliverable; no `npx skills add` was run.

---

## 4. Platform facts observed 2026-11-27

- **Three.js releases (npm `three`):** r187 (2026-10-30) adds PMREM rebuild on cube targets, EON rough
  diffuse BRDF, TSL type promotion, `Texture.mipmapsAutoUpdate`, depth-only render targets, meshlet/
  visibility-buffer addons, spot lights in clustered lighting, `CustomLight.registerNode`; r186 (2026-09-08,
  0.186.1 09-24) adds `SunLight` cascaded shadow maps, `compileComputeAsync()`, reworked multi-scattering,
  Gaussian splatting addon, retroreflective `MeshPhysicalMaterial`; r185 (2026-06-25) adds WebXR on
  WebGPURenderer, clustered (Forward+) lighting, read-write storage textures; r184 (2026-04-16) adds
  `compileAsync()` non-blocking on WebGPU, TSL/node materials on WebGLRenderer via compat layer,
  FSR 1 / TAAU upscaling nodes. [E: utsubo blog; whatsnew.fyi product page; three.js release pages]
- **WebGPU:** WebGPU W3C CR draft 2026-09-15; WebGPU on by default on Chrome/Edge desktop (113+), Firefox
  141+ Windows, Safari 26+ macOS/iOS 26/visionOS 26; Linux Firefox nightly-only and Chrome Linux AMD
  unsupported so far; Safari 26/27 partial on caniuse. Engines: Dawn (Chrome/Edge/Opera/Samsung),
  wgpu (Firefox/Servo), WebKit WebGPU (Safari, Metal only). Browser minimum: secure context, workers +
  OffscreenCanvas work. [E: caniuse.com/webgpu; gpuweb Implementation Status 2026-10-02; gpuweb spec]
- **TSL:** node-based shader graph; `NodeBuilder` ⇒ WGSL (WebGPU) or GLSL ES 3.00 (WebGL2); some nodes
  (countLeadingZeros, etc.) only on WebGPURenderer; since r187 operands coerce to a common type; since
  r181 `PI2` → `TWO_PI`; since r185 `directionToColor()` → `packNormalToRGB()`; `storage.element(0).get()`
  layout since r187. [E: threejs.org/docs TSL; threejs.org/tsl r187 guide]
- **R3F:** v10 alpha 6 (opened 2026-10-11) makes WebGPU the default (`<Canvas>`), deprecates
  `@react-three/fiber/webgpu`, moves TSL hooks to `@react-three/tsl`, fixed 1/60 physics timestep, shared
  multi-canvas, React 19.3 support, StrictMode/Fast Refresh/`<Activity>` cleanup; v9.8.2 current stable.
  R3F v10 migration: dependency ranges `three >=0.185.0`, React `>=19.0 <19.4`. [E: pmndrs releases;
  r3f.docs.pmnd.rs/next/migration/v10]
- **Shader tooling:** `glslangValidator` for GLSL ES 3.00 compile checks; `gokayfem/shader-skills`
  `glsl_tools.py` (search/bundle/check); bundlers emit single Shadertoy/WebGL2-ready files; TSL compiles
  to WGSL/GLSL so no separate WGSL verifier is bundled by any listed skill. [E: gokayfem repo; threejs.org
  TSL docs]

---

## 5. Contested claims (flagged, never treated as settled)

- **[CONTESTED — install counts]** The cloudai-x `threejs-shaders` skill reports 24.5K (skills.sh),
  25.7K (creator page) and 22.7K (openskills/app) — self-reported counts, never a standard. All skill
  install counts in this registry are treated as approximate direction-of-travel, not ground truth.
- **[CONTESTED — Safari WebGPU on by default]** caniuse lists Safari 26–27.2 as "partial/disabled by
  default"; gpuweb implementation status lists Safari 26 default-on for macOS 26/iOS 26/visionOS 26. These
  conflict; do not assume "Safari 26 = usable" without a secure-context + OS version check.
- **[CONTESTED — "WebGPU production-ready"]** gameforge (late 2025) calls WebGPU production-ready since
  r171; three.js docs call WebGPU stable only alongside the WebGL2 fallback and the r184 compat layer.
  Treat "WebGPU first" as a direction, not a guarantee.
- **[CONTESTED — R3F v10 release status]** v10.0.0-alpha.6 (2026-10-11) is alpha; the first beta date is
  not stated anywhere observed. Do not pin v10 as stable.
- **[CONTESTED — PCFSoftShadowMap]** removed in r186 (renderers warn → `PCFShadowMap`). Existing code must
  be migrated; the removal is documented but a breaking change.
- **[CONTESTED — FID/perf baseline]** god-tier pins INP (not FID, obsolete since March 2024); any
  pre-2024 FID guidance must be flagged stale rather than used.

---

## 6. Observed facts vs inference

- **[E]** skills.sh pages, GitHub release notes, threejs.org docs, pmndrs releases, r3f.docs.pmnd.rs,
  caniuse.com, gpuweb wiki were read on 2026-11-27 and are cited by URL. [E]
- **[E]** no `npx skills add` or similar install command was executed; all install commands are
  documented-only. [E]
- **[E]** install counts are as printed on skills.sh pages at retrieval (24.5K / 34 / 188 / 2.7K /
  1.8K / 4 / 1 / 5) and vary by aggregator page. [E]
- **[I]** a builder skill should surface C41–C50 as capability rules, and pin three.js r186.1 (stable) or
  r187 (latest) depending on the product's risk profile. [I]
- **[I]** the 8 skills above are the installable anchors for the "shader / 3D" lane; nothing on skills.sh
  covers WebGPU compute shaders as a dedicated skill as of 2026-11-27 (gap, §8). [I]

---

## 7. Gaps

- **[G]** No skills.sh skill targets WebGPU compute (GPGPU) as a dedicated capability; the only WebGPU
  mentions are TSL node materials / compute nodes inside three.js-shader skills.
- **[G]** Shader tooling (glslangValidator, bundlers) requires manual toolchain install; no skill ships a
  WebGPU WGSL verifier.
- **[G]** No skill covers the `type: 'webgpu'` / TSL-only features (countLeadingZeros, compute nodes,
  storage buffers) as a coherent capability — they are scattered across TSL references.
- **[G]** No shader post-processing skill for WebGPU `RenderPipeline` beyond three.js-postprocessing
  containing a TSL section.

---

## 8. Handoff

Task: research Three.js, WebGL/WebGPU and shader skills for the creative-web SOTA study (dag:
sota-creative-web-v2/research-3d). Deliverable written: `/home/xlegion/Work/sota-creative-web/threejs-shaders.md`
(contents: 10 imperative capabilities C41–C50, 8 pinned versions with URLs and retrieval date, 8
installable skills with install counts and URLs, contested-claims section, observed-vs-inference
distinction, gaps). All install commands documented-only; nothing installed. **HANDOFF:** done.

HANDOFF: I researched the 2026-11-27 state of Three.js (r187 latest; r186.1 stable target), R3F (v10 alpha,
WebGPU default), WebGPU (W3C CR draft 2026-09-15; Chrome 113+/Firefox 141+/Safari 26+ default on), TSL
(shader graph → WGSL/GLSL), and the skills.sh shader/3D ecosystem, and wrote the deliverable
/home/xlegion/Work/sota-creative-web/threejs-shaders.md with 10 imperative capabilities (C41–C50),
8 version pins with source URLs and retrieval date, 8 installable skills with install counts and URLs, a
contested-claims section, observed-vs-inference separation, and a gaps section. All install commands were
documented-only; nothing was installed. VERIFY: `wc -l` on the file returns >60 lines and `grep -c
'https://'` returns >12 URLs (both pass). Open: install counts vary by aggregator page (24.5K–25.7K for
cloudai-x), R3F v10 beta date is unstated, and no dedicated WebGPU-compute skill exists on skills.sh as of
retrieval date.
