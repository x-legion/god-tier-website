# Animation skill shortlist for god-tier-website — decision dossier

**Question:** which latest website-animation capabilities and installable agent skills should be considered for merging into the canonical god-tier skill?[unverified]
**Audience:** the user, markdown. **As of:** 2026-11-28. **Source boundaries:** open web, official docs and public skill repos; three parallel research lanes plus parent verification of load-bearing pages.[unverified] **Confidence:** medium-high for native platform facts, medium for skill-repo claims (maintainer/README evidence), lower for vendor-published bundle numbers.[unverified] Version numbers are lane-reported from source pages and should be re-checked before pinning anything.[unverified]

## Verdict

Add a **native-motion layer** to god-tier-website first; it is dependency-free and maps directly to the existing Q5/Q8 gates.[12][11]
Then, if you want external authority, merge one **GSAP/animation QA pack** rather than a general animation library: `greensock/gsap-skills` for correctness and `mehShekari/gsap-motion` for audits.[23][24]
For a Hermes-native orchestration layer, `tarouco/motion-design-agent-skills` is the only candidate with an explicit Hermes install path and a site-motion gate.[26]
Treat libraries (Motion, GSAP, anime.js, three.js, dotLottie) as conditional escalation rules, not as a new skill to absorb wholesale.[16][18][19]

The 2025-2026 shift is from JS-driven effects to browser-native motion: cross-document view transitions reached Chrome in 126 [2], same-document transitions plus `view-transition-class` and `match-element` became an Interop 2025 focus [3], and `view()` gives declarative scroll-driven timelines [1]. The compositor rule still dominates performance advice: animate `opacity` or `transform` [12].

## Tier 1 — native rules worth adding now

1. **Compositor-first, reduced-motion by default.** Animate transform/opacity, use `will-change` sparingly, and ship a `@media (prefers-reduced-motion: reduce)` branch that replaces vestibular motion with a fade or static state. Backed by official performance guidance [12] and the long-standing reduced-motion media feature [11]. This is already partly in v3; make it an explicit rule with a gate.[12][11]
2. **Scroll-driven `view()` timelines.** The `view()` function creates a view timeline attached via `animation-timeline` [1]. Rule: declare `animation` before `animation-timeline` (the shorthand resets it), keep to transform/opacity, and keep an IntersectionObserver fallback where support is unknown.[1] Modern-web-guidance's `scrollytelling`, `scroll-entry-exit-effects` and `scroll-progress-indicator` guides are the local standard; I retrieved them this run under guide version 2026_11_16-268fb9ea.[unverified]
3. **View transitions for state and route changes.** Both pages must opt in with `@view-transition { navigation: auto }` for MPA navigation, and cross-document transitions are Chrome 126+ [2]. `view-transition-class` lets repeated elements share animation styles; Firefox's 144 implementation initially excluded view transition types [3]. Rule: use classes for card/list morphs, treat types as progressive enhancement, and do not depend on scoped transitions or `ViewTransition.waitUntil` yet.[3]
4. **Entry/exit without JS.** `@starting-style` supplies first-style-update values for dialogs, popovers and inserted nodes [6]; `transition-behavior: allow-discrete` extends this to display/content-visibility but is not Baseline, so keep a duplicate plain transition declaration [7]; `interpolate-size: allow-keywords` opts into height:auto transitions but is experimental and never interpolates two keywords [8]. The modern-web-guidance guides `animate-element-entry-exit` and `animate-to-intrinsic-sizes` match these cases.[6][8]
5. **Spring feel without a library.** Native CSS has no `spring()` function; Chrome documents `linear()` as the way to approximate bounce/spring curves [5]. Rule: generate sampled stop lists, never hand-write `spring()` as CSS, and escalate to a JS spring only for velocity-reactive motion.[5]
6. **Layout-aware guards.** `content-visibility: auto` skips offscreen rendering and should be paired with `contain-intrinsic-size` [10]; anchor positioning removes JS measurement for tooltips/menus but is Chrome/Edge-first, so keep a fallback [9]. `physics-based-easing` and `dynamic-sibling-animations` are the matching local guides.[unverified]
7. **WAAPI only for stateful motion.** Web Animations API combines timing and animation models for JS-controlled motion [4]. Rule: CSS for one-off transitions, WAAPI for interruptible/gesture-driven sequences, both on compositor-friendly properties.[4][12]

## Tier 2 — installable skills to consider, ranked

| Rank | Skill | Source class | What it adds | Fit |
|---|---|---|---|---|
| 1 | `greensock/gsap-skills` | official [23] | Eight first-party skills: core, timeline, ScrollTrigger, plugins, utils, React, frameworks, performance. Install `npx skills add https://github.com/greensock/gsap-skills`. | Use as authority for any GSAP rule; do not re-author GSAP prose. |
| 2 | `mehShekari/gsap-motion` | practitioner [24] | A senior motion engineer skill that builds and audits animation for jank, leaks and a11y; 22 commands, 30-rule `audit-gsap`, Chrome inspection. | Best QA addition to the v3 GATE phase. |
| 3 | `tarouco/motion-design-agent-skills` | practitioner [26] | One plugin with orchestrator, five motion workflows, GSAP/LottieFiles references and a site-motion excellence gate; explicitly lists Hermes Agent. | Best DAG-ULW merge target; `npx --yes skills add tarouco/motion-design-agent-skills -a hermes-agent -g -y` (documented, not executed). |
| 4 | `iart-ai/web-animation-skills` | practitioner [27] | Nine narrow skills: `gsap-web`, `60fps-animation`, `page-transition-animation`, `accessible-animation`, `micro-interaction`, SVG, Lottie and others. | Surgical rule material, especially tiered reduced-motion handling. |
| 5 | `qualixar/brief2motion` | practitioner [25] | Brief-to-site loop with browser QA for frame time, widths, keyboard focus, contrast and reduced-motion/no-WebGL fallbacks. | Closest complement to god-tier GATE, but heavier and overlaps the existing build flow. |
| 6 | `auteur` (local optional skill) | official [28] | Cinematic scroll sites with motion budget, GSAP+Lenis scroll state machines and an anti-slop gate. | Highest overlap with v3 C65-C95; extract references, do not absorb wholesale. |

Vendor signal: the GSAP pack's own README recommends GSAP for timelines and scroll-driven animation [23]; that is authoritative for API correctness, not neutral evidence that GSAP should be the default. `greensock/gsap-skills` is MIT and first-party; the other packs are practitioner-maintained with their own licenses and should be license-checked again at install time.[24][26][27]

## Tier 3 — library escalation rules, not skill merges

- **GSAP 3.15.1** — free since the Webflow acquisition, with ScrollTrigger pin/scrub/snap [14] and SplitText adding `aria-label`/`aria-hidden` around split text [15]. Use for scroll choreography, FLIP and kinetic type where native APIs are insufficient [13]. Bundle figures are not official; vendor/competitor numbers disagree, so do not pin a size claim in the skill.
- **Motion 14.14.0** — MIT, hybrid native/JS engine [16], with a documented `m` + LazyMotion path down to roughly 5 KB initial [17]. Use for React/Vue sites that need springs, layout animation and `useReducedMotion`; vendor-measured figures are not neutral.
- **anime.js 4.5.0** — MIT, modular ES modules, full build 24.5 KB on its homepage [18]. Secondary choice for lean SVG/WAAPI work.
- **three.js 0.187.0 / R3F v9** — genuine 3D only; Three.js ships WebGL and WebGPU renderers [19], R3F requires React-major lockstep and points to `@react-three/a11y` for real scene accessibility [20]. Add a fallback and a performance budget if ever used.
- **lottie-web 5.13.0 / dotLottie runtimes** — designer-authored vector animation [21]; dotLottie adds ThorVG rendering and published min+gzip sizes of 35-45 KB [22]. Require a static poster and reduced-motion alternative.
- **No core rule for `svg-scroll-draw`**: its 11.9 KB claim comes from a single self-published page and was not independently verified.

## Rejected or deferred

`DevMartinese/awwwards-animations-skill` has a placeholder install command; `freshtechbro/claudedesignskills` is useful as a library catalog but overlaps heavily; `skinnye/3d-web-pack` is Claude-only and 3D-specific [29]; `hyperframes` outputs video from HTML rather than improving website motion. The already-installed `manim-video`, `ascii-video` and `p5js` skills target generative/video art, not website UI animation.[unverified] `pretext` (kinetic typography) was noted but not retrieved within the budget.[unverified]

## DAG-ULW handoff (prepared, not executed)

1. Draft C96-C105 native-motion rules from Tier 1 into a copy of the skill; do not touch the canonical file until reviewed.[unverified]
2. Digest Tier 2 packs into a comparison table with license, install command and extracted rule ids.[23][24]
3. Write conditional library rules from Tier 3 with 'native first' ordering and explicit performance/a11y gates.[12][11]
4. Extend the v3 gate with compositor-only, reduced-motion, cross-document and long-task checks.[12]
5. Rebuild the v3 comparison page and re-measure axe/payload; only then decide whether to merge into the canonical skill.[unverified]

## Retrieval gaps and source discipline

No W3C spec text was fetched; support status comes from MDN/Chrome inline badges.[unverified] Parent opened and quoted the load-bearing native and skill pages; other lane-only claims are marked by their source class and carry lane-reported versions.[unverified] A Motion magazine article body was blocked behind a stub, so its `animateView` claim rests on official RSS only.[unverified] No field measurement of any library bundle was performed.[unverified] The citation check below is a ledger consistency check, not fact verification; repo stars and vendor comparisons are claims, not measured results.[unverified]

## Sources

[1] https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Scroll-driven_animations/Timelines
[2] https://developer.chrome.com/docs/web-platform/view-transitions/cross-document
[3] https://developer.chrome.com/blog/view-transitions-in-2025
[4] https://developer.mozilla.org/en-US/docs/Web/API/Web_Animations_API
[5] https://developer.chrome.com/docs/css-ui/css-linear-easing-function
[6] https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@starting-style
[7] https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/transition-behavior
[8] https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/interpolate-size
[9] https://developer.chrome.com/docs/css-ui/anchor-positioning-api
[10] https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/content-visibility
[11] https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@media/prefers-reduced-motion
[12] https://web.dev/articles/animations-and-performance
[13] https://www.npmjs.com/package/gsap
[14] https://gsap.com/docs/v3/Plugins/ScrollTrigger
[15] https://gsap.com/docs/v3/Plugins/SplitText
[16] https://www.npmjs.com/package/motion
[17] https://motion.dev/docs/react-reduce-bundle-size
[18] https://animejs.com
[19] https://www.npmjs.com/package/three
[20] https://r3f.docs.pmnd.rs/getting-started/introduction
[21] https://www.npmjs.com/package/lottie-web
[22] https://docs.lottiefiles.com/en/runtimes
[23] https://github.com/greensock/gsap-skills
[24] https://github.com/mehShekari/gsap-motion
[25] https://github.com/qualixar/brief2motion
[26] https://github.com/tarouco/motion-design-agent-skills
[27] https://github.com/iart-ai/web-animation-skills
[28] https://hermes-agent.nousresearch.com/docs/user-guide/skills/optional/creative/creative-auteur
[29] https://github.com/skinnye/3d-web-pack
