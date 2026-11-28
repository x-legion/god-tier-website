# Local UI/UX/frontend design skill catalog — gap audit (2026-11-27)

Audit scope: the installed Hermes/OMH skill catalog on profile `omh-tui`. Read-only; no skill was installed, modified, or deleted.

Method / evidence:
- `skills_list` → 238 installed skills; 24 categories.
- `skill_view` opened on 14 design-relevant skills (listed below) to confirm existence, readiness `available`, and capability.
- `npx skills list` → project skills under `~/.agents/skills` and `~/.claude/skills` (cross-host view).
- Filesystem `find` confirmed on-disk skill directories and confirmed named-but-absent dependencies.
- `tool_search("figma design file read frames")` → 0 matches; `omh mcp list` → no Figma entry. Figma MCP is **not** available in this session.

## Installed design skills (name — one-line capability)

- **omh-frontend** — Prepares design-system-driven web/TUI UI creation, redesign, responsive states, anti-slop taste bar, accessibility/performance budgets, and implementation handoff; author of DESIGN.md contract discipline.
- **omh-design-quality-gate** — Premium-polish gate that compares a web page, deck, PDF, or poster against a named ordinary-output baseline and requires fresh render QA before PASS.
- **omh-design-orchestration** — Takes broad ownership of a product design problem, composes the four specialist lanes, and emits an executor-neutral handoff.
- **omh-apple-design** — Apple HIG-aware design/review/improve briefs for native iOS/macOS UI, Apple-inspired web, and Apple-style marketing product visuals.
- **omh-award-bar-score** — Scores a web surface per published CSSDA/Awwwards axes and weights, names the binding constraint, and records accessibility/performance tradeoffs.
- **omh-accessibility-audit** — WCAG 2.2 AA evidence gates for keyboard, focus, screen reader, target size, contrast, and reflow, with stable rule IDs and auto/manual fix classes.
- **omh-visual-qa** — Observed-only rendered QA gates for web, image, document, and TUI surfaces with a 0–100 score, PASS/REVISE/BLOCK verdict, viewport/state capture matrix, and CJK checks.
- **omh-frontend-refactor** — Preview-first, behavior-locked refactor planner for oversized UI components; impact-ordered from state architecture to naming, gated on characterization tests.
- **omh-image-cards** — Builds domain-aware image prompt cards for PRs, meetings, reports, issues, and releases, with generated-image/receipt evidence boundaries.
- **omh-localization-review** — Locale terminology, cultural-fit, placeholder/plural/format checks and rendered-QA criteria for translated product surfaces.
- **claude-design** — From-scratch one-off HTML artifacts (landing, prototype, deck, component lab) with surface-first composition, variant generation, and a 10-tell slop self-audit.
- **popular-web-designs** — 54 real design systems (Stripe, Linear, Vercel, Notion, Apple, etc.) as copy-paste HTML/CSS tokens and exact component values.
- **draw-icons** — Designs consistent custom SVG icon sets with an `icons.yaml` DNA, a lint/render/sheet/preview/build CLI, real-size visual review, and UI wiring.
- **baoyu-infographic** — Generates infographic prompts across 21 layouts × 21 styles with faithful data preservation and secret stripping.
- **architecture-diagram** — Dark-themed, self-contained SVG/HTML technical architecture and cloud diagrams with semantic color mapping and a fixed visual system.
- **p5js** — p5.js creative-coding pipeline for generative art, data viz, shaders, WebGL/3D, interaction, and headless PNG/GIF/MP4/SVG export.
- **modern-web-guidance** — Mandatory current-platform lookup for HTML/CSS/client-side JS (dialogs, container queries, view transitions, scroll-driven motion, forms, a11y, Core Web Vitals) before writing code.

Adjacent capabilities present (usable by a designer but not design skills proper):

- **ascii-video** — Converts video/audio to colored ASCII MP4/GIF (experimental motion/visual output).
- **manim-video** — 3Blue1Brown-style math/algorithm animation authoring and rendering.
- **dogfood** — Exploratory web-app QA that supplies observed issues and screenshots into visual-QA verdicts.
- **omh-materials-package** — Deck/PDF/spreadsheet/document generation and binary export handoffs.
- **omh-lifecycle-growth** — In-app onboarding/activation journey and growth-experiment planning.

Requested "one-line capability each" count: 17 core + 5 adjacent = 22 skills; every name above was confirmed present in `skills_list` and, for the 14 opened with `skill_view`, in the local skill directory too.

## Coverage map

| Designer need | Locally covered by | Strength | Concrete gap |
|---|---|---|---|
| Design brief / scoping / taste bar | omh-frontend, claude-design, omh-design-orchestration | Strong | No standalone design-research or user-research craft skill (interviews, usability tests, personas, journey maps). |
| Design system / tokens / DESIGN.md | omh-frontend (contract), popular-web-designs (tokens) | Partial | **design-md** token-spec author/lint/diff/export and DTCG/Tailwind export is absent, though `omh-frontend` and `claude-design` both name it as the intended tool. |
| One-off artifact design (landing, prototype, deck) | claude-design | Strong | — |
| Brand-matched visual vocabulary | popular-web-designs (54 systems) | Strong | Templates are snapshots, not a live/updatable token source; no diff against upstream design systems. |
| Iconography | draw-icons | Strong | — |
| Infographics / visual summaries | baoyu-infographic, omh-image-cards | Strong | — |
| Diagrams | architecture-diagram (infra/tech only) | Partial | **concept-diagrams** and **excalidraw** (hand-drawn/general diagrams) absent despite being named as related. |
| Generative / motion visuals | p5js, ascii-video, manim-video | Strong | No dedicated Lottie/After-Effects-style motion-spec authoring skill. |
| Design → code from Figma | omh-frontend (frame → DESIGN.md tokens) | Blocked | **Figma MCP unavailable** (`mcp__figma__*` absent, `omh mcp list` has no figma entry); that path cannot execute. |
| Component implementation & refactor | omh-frontend, omh-frontend-refactor | Strong | No Storybook/component-library generation or governance skill; component-registry adoption is covered but library authoring is not. |
| Screenshot-to-code | none | Missing | No skill converts a supplied screenshot into structured tokens/components; claude-design reads screenshots for fidelity only. |
| Accessibility | omh-accessibility-audit | Strong (audit) | No dedicated remediation-implementation skill; fixes route back to omh-frontend. |
| Visual QA | omh-visual-qa, dogfood | Strong | Gates depend on `browser_vision` / `browser_cdp` / `browser_console` tools that are not in this session's tool list; self-capture can be unavailable. |
| Performance / Core Web Vitals | omh-frontend (budgets), modern-web-guidance | Strong | — |
| Award-level polish | omh-award-bar-score, omh-design-quality-gate | Strong | Published axes/weights must be supplied or read from the award body; no bundled snapshot. |
| Localization / CJK | omh-localization-review, omh-frontend, omh-visual-qa | Strong | — |
| Platform best practices (current APIs) | modern-web-guidance | Strong | Requires outbound network for `npx` retrieval; offline runs cannot consult guides. |
| HTML artifact serving/preview | none | Missing | **generative-widgets** (cloudflared tunnel) absent, though `popular-web-designs` documents serving through it. Local file + browser tool is the only preview path. |
| Design ops / handoff governance | omh-design-orchestration, omh-deliverable-package, omh-verification-gate | Strong | — |

`npx skills list` cross-check: design-relevant project skills are **draw-icons** and **modern-web-guidance** (both duplicate catalog entries). The remaining project skills (docx, pptx, xlsx, pdf, convert-documents-to-markdown, superwhisper, gemini-api-cli, caveman family, cf-cli, hf-cli, diagnose-crash, netlify-*) are deliverable/tooling skills, not UI/UX design skills. No additional design capability exists only in project scope.

## Prioritized gap list

- **P0 — design-md is missing** (confirmed absent). `omh-frontend` explicitly says to author/lint/diff/export DESIGN.md "through it" when available, and `claude-design` lists it as the only way to produce a formal token spec. Without it there is no WCAG contrast check, DTCG/Tailwind export, or durable token-spec validation. Highest-leverage single install.
- **P0 — Figma MCP is not connected** (confirmed absent). `omh-frontend`'s Figma-frame → DESIGN.md tokens flow is unusable; "figma to code" is a listed routing signal with no execution path. Needs `hermes mcp install figma` (or equivalent) before design-to-code claims.
- **P1 — no user-research / UX research craft skill.** Installed coverage is strong on producing and judging surfaces, weak on discovering what to build: no interview guide, usability-test protocol, affinity mapping, persona, or journey-map skill. Nearest (omh-product-discovery-validation) is business validation, not interaction research.
- **P1 — no Storybook / component-library authoring or token-governance skill.** Registry *adoption* is covered by `omh-frontend`; building and versioning a component library is not.
- **P1 — no screenshot-to-code skill.** A supplied mockup can be read for fidelity by `claude-design` but there is no structured screenshot → tokens/components pipeline.
- **P2 — concept-diagrams and excalidraw absent.** Both are named as related skills by installed skills; general/hand-drawn diagramming falls back to `architecture-diagram`'s dark tech aesthetic, which its own SKILL.md says to avoid for non-infra subjects.
- **P2 — generative-widgets absent.** `popular-web-designs` references it for serving artifacts via cloudflared tunnel; no local preview/serve alternative is packaged.
- **P2 — browser evidence tools not in this session.** `omh-visual-qa` defines self-capture gates around `browser_vision`, `browser_cdp`, and `browser_console`, none of which are in this session's tool list; PASS can still be reached from wrapper/executor/user captures, but the agent cannot self-verify.
- **P2 — no dedicated motion-spec skill** (Lottie/AE-style timing/easing spec). Motion is covered inside `claude-design`, `omh-frontend`, and `p5js`, but no standalone authoring/validation workflow exists.

## Verification performed

- `skills_list` returned `count: 238`; all 22 names above appear in it.
- `skill_view` returned `success: true` for 14 core skills: omh-frontend, omh-design-quality-gate, omh-apple-design, omh-accessibility-audit, omh-visual-qa, modern-web-guidance, popular-web-designs, claude-design, draw-icons, baoyu-infographic, omh-award-bar-score, omh-design-orchestration, architecture-diagram, omh-frontend-refactor, p5js, omh-image-cards, omh-localization-review (17 views total).
- Filesystem check confirmed on-disk directories for draw-icons, modern-web-guidance, popular-web-designs, claude-design, baoyu-infographic, architecture-diagram, p5js, ascii-video, manim-video under `~/.hermes/profiles/omh-tui/skills/`.
- Filesystem + `omh mcp list` + `tool_search` confirmed design-md, excalidraw, generative-widgets, concept-diagrams, and Figma MCP are not present.
- No writes to any skills directory; only this report file was created.
