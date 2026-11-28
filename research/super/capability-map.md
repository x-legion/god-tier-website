# Canonical capability map — SOTA UI/UX/frontend skills → one super-skill

Collapses all **20 ranked installable skills** (`ecosystem.md`) and **22 local design skills** (`local-catalog.md`: 17 core + 5 adjacent) into distinct, non-duplicated capabilities. 40 canonical rows.

**Conventions**
- **Canonical rule** — one terse imperative; the single authoritative behavior for that capability.
- **Source skill ids** — real ids from the two inputs, in backticks. Installable skills use `owner/repo@skill`; local skills use their catalog name. A capability with no installed source is marked `— (gap: …)` and is a named coverage hole, not an invented mapping.
- **DEDUP = Y** iff the capability is supplied by **more than one** source skill (≥2 real ids). `N` means a single source or a gap. Counting ids in the Source column reproduces the DEDUP column exactly.
- **Lifecycle phase** — Discover → Define → Author → Build → Verify → Ship → Operate/Maintain.

| # | Canonical capability | Canonical rule (imperative) | Source skill ids collapsed | Phase | DEDUP |
|---|---|---|---|---|---|
| 1 | Aesthetic direction | Pick an explicit aesthetic direction before writing UI; reject generic AI styling. | `anthropics/skills@frontend-design`, `leonxlnx/taste-skill@design-taste-frontend`, `leonxlnx/taste-skill@high-end-visual-design`, `nextlevelbuilder/ui-ux-pro-max-skill@ui-ux-pro-max` | Define | Y |
| 2 | Anti-slop taste bar / slop detection | Detect and delete AI-slop tells; hold one explicit anti-generic taste bar at every stage. | `anthropics/skills@frontend-design`, `pbakaus/impeccable@impeccable`, `claude-design`, `omh-frontend` | Define | Y |
| 3 | UX research / discovery | Discover user needs with interviews, personas, journeys and usability tests before designing. | — (gap: no UX-research craft skill installed; nearest `omh-product-discovery-validation` is business validation) | Discover | N |
| 4 | Design brief & orchestration | Scope the design problem, compose the specialist lanes, and emit one executor-neutral handoff. | `omh-design-orchestration`, `omh-frontend`, `claude-design` | Discover | Y |
| 5 | Design-system authoring (DESIGN.md contract) | Author and maintain a single DESIGN.md token/component contract that code must obey. | `omh-frontend`, `claude-design`, `wshobson/agents@tailwind-design-system` | Define | Y |
| 6 | Token spec author / lint / export (design-md) | Author, lint, diff and export a formal token spec with WCAG contrast checks and DTCG/Tailwind output. | — (gap: `design-md` absent) | Define | N |
| 7 | Token extraction from codebase | Extract existing tokens, components and patterns from the codebase before redesigning it. | `arvindrk/extract-design-system@extract-design-system`, `omh-frontend` | Define | Y |
| 8 | Design-system library & design intelligence | Search a curated catalog of real systems, styles, palettes, font pairings and UX guidelines before inventing values. | `popular-web-designs`, `nextlevelbuilder/ui-ux-pro-max-skill@ui-ux-pro-max` | Define | Y |
| 9 | Theme presets | Apply a professional font/color preset consistently to pages, docs and reports. | `anthropics/skills@theme-factory`, `popular-web-designs` | Define | Y |
| 10 | Iconography & real assets | Design one consistent SVG icon set from an `icons.yaml` DNA and use real photos/icons, never generic placeholders. | `draw-icons`, `leonxlnx/taste-skill@design-taste-frontend`, `uizze/uizze@uizze-ui` | Author | Y |
| 11 | Infographics & visual prompt cards | Generate layout/style-faithful infographic and image prompt cards with data preserved and secrets stripped. | `baoyu-infographic`, `omh-image-cards` | Author | Y |
| 12 | Technical architecture diagrams | Produce self-contained dark-themed SVG/HTML infra and cloud diagrams with semantic color mapping. | `architecture-diagram` | Author | N |
| 13 | Concept / hand-drawn diagrams | Use a general-purpose diagram idiom for non-infra subjects instead of forcing the dark tech aesthetic. | — (gap: `concept-diagrams` and `excalidraw` absent) | Author | N |
| 14 | Generative & programmatic visuals | Author generative art, data viz, shaders and programmatic video with headless export. | `p5js`, `ascii-video`, `manim-video` | Author | Y |
| 15 | Motion craft / design-engineering detail | Apply motion, micro-detail and craftsmanship principles to every interactive state. | `emilkowalski/skill@emil-design-eng`, `claude-design`, `omh-frontend` | Author | Y |
| 16 | Dedicated motion-spec authoring | Write and validate a standalone timing/easing motion spec for handoff. | — (gap: no Lottie/AE-style motion-spec skill) | Author | N |
| 17 | Canvas / static visual art | Design posters and static visual art directly in canvas-based environments. | `anthropics/skills@canvas-design` | Author | N |
| 18 | One-off HTML artifact authoring | Build from-scratch HTML landing pages, prototypes, decks and component labs surface-first with variants. | `claude-design`, `anthropics/skills@web-artifacts-builder` | Author | Y |
| 19 | Artifact serving / preview | Serve and preview the built artifact through a shareable tunnel before sign-off. | — (gap: `generative-widgets` absent; local file + browser tool only) | Ship | N |
| 20 | Platform best-practice lookup | Consult current platform docs before writing HTML/CSS/client-side JS. | `modern-web-guidance` | Build | N |
| 21 | React / Next performance rules | Apply prioritized React/Next performance rules with before/after code and honor the perf budget. | `vercel-labs/agent-skills@vercel-react-best-practices`, `omh-frontend` | Build | Y |
| 22 | Mobile app UI & performance rules | Apply mobile-first iOS/Android and RN/Expo rules for layout, animation, images and state. | `vercel-labs/agent-skills@vercel-react-native-skills`, `sleekdotdesign/agent-skills@sleek-design-mobile-apps`, `omh-apple-design` | Build | Y |
| 23 | React composition patterns | Scale components with compound APIs and state lifting; reject boolean-prop proliferation. | `vercel-labs/agent-skills@vercel-composition-patterns` | Build | N |
| 24 | Component sourcing & customization | Source registry components via CLI and customize them into the project's token system. | `shadcn-ui/ui@shadcn`, `omh-frontend` | Build | Y |
| 25 | Component-library authoring / governance | Build, version and govern a Storybook-style component library with token ownership. | — (gap: no component-library authoring skill) | Build | N |
| 26 | Frontend refactor planning | Plan preview-first, behavior-locked refactors in impact order, gated on characterization tests. | `omh-frontend-refactor` | Maintain | N |
| 27 | UI guideline audit gate | Audit UI code against interface guidelines and emit exact `file:line` findings. | `vercel-labs/agent-skills@web-design-guidelines` | Verify | N |
| 28 | Structured critique / design review | Deliver specific, ranked, actionable critique against HIG and design principles. | `pbakaus/impeccable@critique`, `pbakaus/impeccable@impeccable`, `omh-apple-design` | Verify | Y |
| 29 | Final polish pass | Tighten spacing, sharpen type and clean edges in a dedicated final refinement pass. | `pbakaus/impeccable@polish`, `leonxlnx/taste-skill@design-taste-frontend`, `omh-design-quality-gate` | Verify | Y |
| 30 | Rendered visual QA gate | Run observed-only rendered QA across viewport/state captures and return a score with PASS/REVISE/BLOCK. | `omh-visual-qa`, `dogfood`, `leonxlnx/taste-skill@design-taste-frontend` | Verify | Y |
| 31 | Award-bar scoring | Score the surface on published CSSDA/Awwwards axes, name the binding constraint and record tradeoffs. | `omh-award-bar-score` | Verify | N |
| 32 | Accessibility audit (WCAG 2.2 AA) | Gate keyboard, focus, screen reader, target size, contrast and reflow with stable rule IDs and evidence. | `omh-accessibility-audit`, `vercel-labs/agent-skills@web-design-guidelines`, `omh-frontend` | Verify | Y |
| 33 | Accessibility remediation implementation | Implement a11y fixes in code against the audit's rule IDs. | — (gap: no dedicated remediation skill; fixes route back to `omh-frontend`) | Verify | N |
| 34 | Localization / CJK QA | Check locale terminology, cultural fit, placeholders/plurals/format and rendered CJK quality. | `omh-localization-review`, `omh-visual-qa`, `omh-frontend` | Verify | Y |
| 35 | Screenshot-to-code | Convert a supplied screenshot into structured tokens and components. | — (gap: no screenshot-to-code skill) | Author | N |
| 36 | Figma-frame-to-code | Read Figma frames into DESIGN.md tokens and components. | — (blocked gap: Figma MCP not connected; intended path is `omh-frontend`) | Author | N |
| 37 | Apple HIG design / review | Design, review and improve native and Apple-inspired web/marketing surfaces against Apple HIG. | `omh-apple-design` | Define | N |
| 38 | Design handoff & ops governance | Emit executor-neutral handoffs with verification gates and deliverable/evidence tracking. | `omh-design-orchestration`, `omh-frontend`, `omh-deliverable-package`, `omh-verification-gate` | Ship | Y |
| 39 | Materials package / binary export | Generate deck, PDF, spreadsheet and document deliverables with export handoffs. | `omh-materials-package` | Ship | N |
| 40 | Lifecycle growth / onboarding | Plan in-app onboarding, activation journeys and growth experiments. | `omh-lifecycle-growth` | Operate | N |

## Coverage check (all 42 source skills consumed)

- **Installable (20):** `frontend-design`, `vercel-react-best-practices`, `web-design-guidelines`, `design-taste-frontend`, `emil-design-eng`, `vercel-composition-patterns`, `ui-ux-pro-max`, `high-end-visual-design`, `impeccable`, `uizze-ui`, `vercel-react-native-skills`, `shadcn`, `canvas-design`, `extract-design-system`, `web-artifacts-builder`, `theme-factory`, `polish`, `critique`, `tailwind-design-system`, `sleek-design-mobile-apps` — all appear in ≥1 row (note: `polish`, `critique`, `impeccable`, `high-end-visual-design` collapse into shared rows, which is the intended dedup).
- **Local (22):** `omh-frontend`, `omh-design-quality-gate`, `omh-design-orchestration`, `omh-apple-design`, `omh-award-bar-score`, `omh-accessibility-audit`, `omh-visual-qa`, `omh-frontend-refactor`, `omh-image-cards`, `omh-localization-review`, `claude-design`, `popular-web-designs`, `draw-icons`, `baoyu-infographic`, `architecture-diagram`, `p5js`, `modern-web-guidance`, `ascii-video`, `manim-video`, `dogfood`, `omh-materials-package`, `omh-lifecycle-growth` — all appear in ≥1 row.
- **Named gaps (9 rows):** UX research, design-md token spec, concept/hand-drawn diagrams, motion-spec authoring, artifact serving, component-library authoring, a11y remediation, screenshot-to-code, Figma-frame-to-code.
- **DEDUP account:** 21 rows marked Y (≥2 real source ids), 19 rows marked N (single source or gap). Verified by parsing the Source column: 0 mismatches, 0 duplicate capability names.
