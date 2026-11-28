# Consolidated SOTA UI/UX Frontend Design Dossier — decision-grounding

**Retrieval date: 2026-11-27.** All source observations below were made on 2026-11-27 by one of the four research lanes; this dossier re-states them without re-fetching.

**Provenance / discipline note.** This synthesis read exactly four inputs: `ecosystem.md`, `design-practice.md`, `tools-repos.md`, `local-catalog.md` in this directory (the DAG-directory copies are lane *handoffs*, not deliverables, and were used only to confirm that). Every factual claim here is either (a) transcribed from those files with its source URL preserved, or (b) explicitly marked as synthesis inference. No source was visited by this synthesis, no skill was installed, no command executed, and no version was recalled from memory.

**Evidence tags:** `[E]` = observed by a lane on a named URL (verified within the lane's retrieval); `[I]` = inference by this synthesis (decision-grounding judgement, not an observed fact); `[G]` = retrieval gap / not observed / contested.

Provenance key: **Eco** = `ecosystem.md`, **DP** = `design-practice.md`, **Tools** = `tools-repos.md`, **Local** = `local-catalog.md`.

---

## 1. Executive verdict

**Bottom line `[I]`:** For a 2026 UI/UX frontend effort, the defensible stack is: WCAG 2.2 AA as the conformance target; DTCG 2025.10 stable tokens as the exchange format; semantic-HTML-first component source with progressive enhancement; INP as the responsive-performance metric; and a toolchain pinned to shadcn CLI 4.23.1 + Tailwind 4.3.5 + React 19.3.1 + Next 16.4.6 (no React 20 stable). For agent skill augmentation, the highest-signal installable skills are `anthropics/skills@frontend-design` (1.2M installs) and the three Vercel `agent-skills` entries; locally, the biggest gaps are the missing `design-md` token-spec tool and the unconnected Figma MCP.

**What is actually verified `[E]`:**
- WCAG 2.2 is a W3C Recommendation (published 2023-10-05, updated 2024-12-12), approved as ISO/IEC 40500:2025; the 2026 EN 301 549 uses 2.2. W3C explicitly extends WCAG to AI web interfaces. [DP P1 — https://www.w3.org/WAI/standards-guidelines/wcag/]
- DTCG published its first **stable** Design Tokens Format 2025.10 on 2025-10-28 as three Final Community Group Reports. [DP P6 — https://www.w3.org/community/reports/design-tokens/CG-FINAL-format-20251028/]
- INP replaced FID as a Core Web Vital in March 2024. [DP P17 — https://web.dev/articles/inp]
- Installed versions observed on npm/GitHub on 2026-11-27: shadcn CLI 4.23.1, Tailwind 4.3.5, React 19.3.1 (canary still 19.3.0-canary-*), Next 16.4.6, Vite 8.4.0, TypeScript 7.0.2. [Tools §1 — https://registry.npmjs.org/shadcn/latest , https://registry.npmjs.org/tailwindcss/latest , https://registry.npmjs.org/react/latest , https://registry.npmjs.org/next/latest , https://registry.npmjs.org/vite/latest , https://registry.npmjs.org/typescript/latest]
- The local catalog is strong on producing and judging surfaces (17 core design skills) but has confirmed capability holes. [Local — https://github.com/anthropics/skills is not evidence for local state; local evidence is `skills_list`/`skill_view`/`find`/`omh mcp list` recorded in Local]

**What is explicitly not verified `[G]`:** WCAG 3.0 conformance (draft); "75% average metric gains" from testing (unattributed); Figma/Adobe trend percentages (self-report); React 20 (does not exist as stable); `npx skills add` commands (documented, never executed); Figma MCP availability (absent in session).

---

## 2. Ranked top SOTA installable skills (exact commands + sources)

Ranking is by install count observed on the individual skills.sh detail page on 2026-11-27, as recorded by the ecosystem lane. HIGH = 1K+ installs or official first-party source; LOW = below 1K. Commands are the CLI-documented `npx skills add <owner>/<repo>@<skill> -g -y` form; flags `-g/--global` ("install to user directory instead of project") and `-y/--yes` ("skip all confirmation prompts") and the `<source>@<skill>` selector were verified from the CLI docs at `https://raw.githubusercontent.com/vercel-labs/skills/main/docs/commands.md`. **These are documented commands, not executed commands** `[E]`; no install was performed `[G]`.

| # | Package id | Capability (as observed) | Installs | Source (skills.sh detail) | Exact install command |
|---|---|---|---|---|---|
| 1 | `anthropics/skills@frontend-design` | Distinctive, production-grade frontend interfaces; picks an aesthetic direction first, rejects generic AI styling | 1.2M | https://skills.sh/anthropics/skills/frontend-design | `npx skills add anthropics/skills@frontend-design -g -y` |
| 2 | `vercel-labs/agent-skills@vercel-react-best-practices` | 70 prioritized React/Next.js performance rules with before/after code | 938.3K | https://skills.sh/vercel-labs/agent-skills/vercel-react-best-practices | `npx skills add vercel-labs/agent-skills@vercel-react-best-practices -g -y` |
| 3 | `vercel-labs/agent-skills@web-design-guidelines` | Audits UI code against Vercel Web Interface Guidelines, outputs `file:line` findings | 913.6K | https://skills.sh/vercel-labs/agent-skills/web-design-guidelines | `npx skills add vercel-labs/agent-skills@web-design-guidelines -g -y` |
| 4 | `leonxlnx/taste-skill@design-taste-frontend` | Builds/redesigns company sites with deal-token palettes, real photos/icons, browser-verified checks, finish gate | 834.6K | https://skills.sh/leonxlnx/taste-skill/design-taste-frontend | `npx skills add leonxlnx/taste-skill@design-taste-frontend -g -y` |
| 5 | `emilkowalski/skill@emil-design-eng` (slug); install uses `emilkowalski/skills` (plural) | Emil Kowalski design-engineering principles: motion, detail, craftsmanship | 487.1K | https://skills.sh/emilkowalski/skill/emil-design-eng | `npx skills add emilkowalski/skills@emil-design-eng -g -y` |
| 6 | `vercel-labs/agent-skills@vercel-composition-patterns` | React composition patterns that scale (compound components, state lifting, no boolean-prop proliferation) | 476.6K | https://skills.sh/vercel-labs/agent-skills/vercel-composition-patterns | `npx skills add vercel-labs/agent-skills@vercel-composition-patterns -g -y` |
| 7 | `nextlevelbuilder/ui-ux-pro-max-skill@ui-ux-pro-max` | Searchable design intelligence: 50+ styles, 192 palettes, 74 font pairings, 119 UX guidelines across 22 stacks | 475.9K | https://skills.sh/nextlevelbuilder/ui-ux-pro-max-skill/ui-ux-pro-max | `npx skills add nextlevelbuilder/ui-ux-pro-max-skill@ui-ux-pro-max -g -y` |
| 8 | `leonxlnx/taste-skill@high-end-visual-design` | Premium/luxury editorial aesthetic (catalog-stale — see §7) | 458.9K | https://skills.sh/leonxlnx/taste-skill/high-end-visual-design | `npx skills add leonxlnx/taste-skill@high-end-visual-design -g -y` |
| 9 | `pbakaus/impeccable@impeccable` | Full design vocabulary: 24 steer/review/finish commands + 62-rule deterministic AI-slop detector | 439.8K | https://skills.sh/pbakaus/impeccable/impeccable | `npx skills add pbakaus/impeccable@impeccable -g -y` |
| 10 | `uizze/uizze@uizze-ui` | Applies Uizze design resources (guidance, app references, fonts, icons) to UI being built | 408.2K | https://skills.sh/uizze/uizze/uizze-ui | `npx skills add uizze/uizze@uizze-ui -g -y` |
| 11 | `vercel-labs/agent-skills@vercel-react-native-skills` | 16 React Native/Expo rules (performance, layout, animation, images, state, architecture) | 292.1K | https://skills.sh/vercel-labs/agent-skills/vercel-react-native-skills | `npx skills add vercel-labs/agent-skills@vercel-react-native-skills -g -y` |
| 12 | `shadcn-ui/ui@shadcn` | shadcn/ui component usage, customization, Tailwind integration via CLI | 162.5K | https://skills.sh/shadcn/ui/shadcn | `npx skills add shadcn-ui/ui@shadcn -g -y` |
| 13 | `anthropics/skills@canvas-design` | Design generation/iteration in canvas environments (posters, static visual art) | 141.4K | https://skills.sh/anthropics/skills/canvas-design | `npx skills add anthropics/skills@canvas-design -g -y` |
| 14 | `arvindrk/extract-design-system@extract-design-system` | Extracts tokens, components and patterns from an existing codebase | 132.2K | https://skills.sh/arvindrk/extract-design-system/extract-design-system | `npx skills add arvindrk/extract-design-system@extract-design-system -g -y` |
| 15 | `anthropics/skills@web-artifacts-builder` | Builds rich multi-file web artifacts for Claude artifact workflows | 124.8K | https://skills.sh/anthropics/skills/web-artifacts-builder | `npx skills add anthropics/skills@web-artifacts-builder -g -y` |
| 16 | `anthropics/skills@theme-factory` | Professional font/color themes (10 presets) for slides, docs, reports, HTML landing pages | 108.0K | https://skills.sh/anthropics/skills/theme-factory | `npx skills add anthropics/skills@theme-factory -g -y` |
| 17 | `pbakaus/impeccable@polish` | Final-pass visual refinement: spacing, type, edges | 85.2K | https://skills.sh/pbakaus/impeccable/polish | `npx skills add pbakaus/impeccable@polish -g -y` |
| 18 | `pbakaus/impeccable@critique` | Structured, actionable, ranked design critique | 82.6K | https://skills.sh/pbakaus/impeccable/critique | `npx skills add pbakaus/impeccable@critique -g -y` |
| 19 | `wshobson/agents@tailwind-design-system` | Tailwind design-system implementation: tokens, variants, component patterns | 75.9K | https://skills.sh/wshobson/agents/tailwind-design-system | `npx skills add wshobson/agents@tailwind-design-system -g -y` |
| 20 | `sleekdotdesign/agent-skills@sleek-design-mobile-apps` | Mobile-first design principles for iOS/Android (LOW signal: 13 installs) | 13 | https://skills.sh/sleekdotdesign/agent-skills/sleek-design-mobile-apps | `npx skills add sleekdotdesign/agent-skills@sleek-design-mobile-apps -g -y` |

Cross-checks and exclusions `[E]`: the long-form commands on the source pages (e.g. `npx skills add https://github.com/anthropics/skills --skill frontend-design`) are recorded in `ecosystem.md` and agree on skill names. Repo evidence: `https://github.com/anthropics/skills` (21 skills, 4.0M total installs, 201,043 stars, Apache-2.0 on many skills, created 2025-09-22); `https://github.com/vercel-labs/agent-skills` (MIT, 284 commits, created 2025-12-08); `https://github.com/pbakaus/impeccable` (Apache-2.0). Curated entries in `https://github.com/ComposioHQ/awesome-claude-skills` (anydesign, swiftui-design-skill, Brand Build Skills, imagen, Pixelbin) were **excluded from ranking** because no skills.sh install count or `npx skills add` command was observed for them. `react-view-transitions` and `writing-guidelines` exist in `https://github.com/vercel-labs/agent-skills/tree/main/skills` but had no skills.sh detail page checked, so no install count was captured.

**Ranking priority for a UI/UX build `[I]`:** (1) `frontend-design` + (2) `web-design-guidelines` + (3) `vercel-react-best-practices` give aesthetic direction, audit gate, and performance rules; add `pbakaus/impeccable` for critique/polish and `arvindrk/extract-design-system` for reverse-engineering an existing codebase. This is an inference from the observed capability descriptions, not a lane-tested comparison.

---

## 3. Current design practices (with citations)

Source classes: **official** = standards body / government / platform owner; **practitioner-heuristic** = consultancy or vendor guidance, not an empirical finding; **unattributed** = unverified. All retrieved 2026-11-27.

### Accessibility baseline — official
- **P1 — WCAG 2.2 Level AA is the current conformance target, not 2.1.** W3C Recommendation 2023-10-05, updated 2024-12-12; ISO/IEC 40500:2025; EN 301 549 (2026) uses 2.2; applies to dynamic content, mobile, multimedia **and AI web interfaces**, extendable to native via WCAG2ICT. Overview page updated 2026-09-17. [E, official] https://www.w3.org/WAI/standards-guidelines/wcag/
- **P2 — Implement the nine WCAG 2.2 additions:** 2.4.11 Focus Not Obscured (Min, AA), 2.4.12 (Enhanced, AAA), 2.4.13 Focus Appearance (AAA), 2.5.7 Dragging Movements (AA), 2.5.8 Target Size Min (AA), 3.2.6 Consistent Help (A), 3.3.7 Redundant Entry (A), 3.3.8 Accessible Authentication Min (AA), 3.3.9 Enhanced (AAA). Corollaries: focus ≥3:1 contrast and 2-CSS-pixel-perimeter area; non-dragging alternative; no cognitive-function-test-only login; no redundant re-entry. [E, official] https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/
- **P3 — Do not claim WCAG 3.0 conformance.** Latest Working Drafts 2026-03-03 and 2026-09-10 explicitly say guidelines "should be considered drafts and should not be considered as final content of WCAG 3.0"; FAQ updated 2026-10-13; AG WG not planning WCAG 2.3. [E, official, CONTESTED] https://www.w3.org/TR/2026/WD-wcag-3.0-20260910/ · https://www.w3.org/TR/2026/WD-wcag-3.0-20260303/ · https://www.w3.org/WAI/standards-guidelines/wcag/faq/
- **P4 — WCAG-EM 2.0 for structured evaluation** (First Draft Note 2026-02-05 — methodology still draft). [E, official] https://www.w3.org/WAI/news/2/
- **P5 — Cognitive accessibility as an explicit workstream:** reduce memory/executive-function load, supported decision-making, predictable conversational agents. [E, official draft notes] https://www.w3.org/TR/coga-research-modules/ · https://www.w3.org/TR/coga-voice/ · https://www.w3.org/WAI/cognitive/

### Design systems and tokens
- **P6 — Adopt stable DTCG Design Tokens Format 2025.10** (Format, Color, Resolver Final Community Group Reports, 2025-10-28) for cross-tool exchange; tool support reported includes Figma, Penpot, Sketch, Tokens Studio, Style Dictionary, Terrazzo. NOT a W3C Standard / not on the W3C Standards Track. [E, official CG report, CONTESTED] https://www.w3.org/community/reports/design-tokens/CG-FINAL-format-20251028/ · https://www.w3.org/community/reports/design-tokens/CG-FINAL-color-20251028/ · https://www.w3.org/community/reports/design-tokens/CG-FINAL-resolver-20251028/ · https://www.designtokens.org/tr/2025.10/
- **P7 — Accessibility at component source:** semantic HTML first (accurate accessibility tree), main content available without CSS, works without JavaScript, landmarks/H1→H2→H3 order, labels on form controls, meaningful alt text. GDS Way reviewed 2026-09-23; GOV.UK guidance updated 2026-01-16. [E, official] https://gds-way.digital.cabinet-office.gov.uk/manuals/accessibility.html · https://design-system.service.gov.uk/accessibility/accessibility-strategy/
- **P8 — Reuse an accessibility-certified component library and pin current versions** (GOV.UK Frontend v5.0.0 2023-12-08 gave WCAG 2.2 AA components; v6.6.0 released 2026-10-15). Caveat from owner: accessible components do NOT make a service accessible; research/design/dev/testing still required. Policy: target latest WCAG published ≥1 year. [E, official] https://design-system.service.gov.uk/ · https://design-system.service.gov.uk/accessibility/ · https://www.gov.uk/guidance/guidance-and-tools-for-digital-accessibility
- **P9 — Four-tier design guidance hierarchy:** principles, usability heuristics, patterns, team charters; mature teams use all four. [E, practitioner-heuristic, 2025-04-18] https://www.nngroup.com/articles/design-guidance/

### Accessibility-first UI / neuroinclusion — practitioner
- **P10 — Neuroinclusive design:** simplicity, clarity, control, support, co-creation; high contrast, no colour-only signalling, identifiable controls, useful (non-redundant) alt text. [E, practitioner-heuristic] https://www.nngroup.com/topic/accessibility/ · https://www.nngroup.com/articles/accessibility-inclusivity-study-guide/
- **P11 — ~5-user usability testing survives the AI era** (learnability, efficiency, memorability, errors, satisfaction; realistic tasks; test→fix→test). Index dated 2026-11-06. The "75% average metric gains" figure is **unattributed** `[G]`. [E, practitioner-heuristic] https://www.nngroup.com/articles/usability-101-introduction-to-usability/

### AI-generated UI / agentic patterns — practitioner
- **P12 — Treat AI agents as users:** they navigate, fill forms, compare, transact; design for vision-based, DOM/accessibility-tree, and API-style interaction; semantics/accessibility benefit both. [E, practitioner-heuristic, 2026-04-10] https://www.nngroup.com/articles/ai-agents-as-users/
- **P13 — Scope generative features narrowly; chat is not always the answer.** Lead with user value; GenUI can generate focused interfaces. [E, practitioner-heuristic, 2026-09-18] https://www.nngroup.com/articles/designing-ai-study-guide/
- **P14 — Hybrid prompt+GUI patterns and prompt suggestions** lower articulation load; buttons/checkboxes in chat reduce typing/memory load; GenAI output still follows web-writing principles. Same URL as P13. [E, practitioner-heuristic]
- **P15 — Site chatbots: be direct; state capabilities and limits; offer suggestions; avoid sparkles-as-sole-signal.** Same URL as P13. [E, practitioner-heuristic]
- **P16 — Guard autonomy in agentic flows.** Survey of 521 UX practitioners (2026-10-23): 66% used an agentic tool (85% startups vs 36% nonprofits), 99% had genAI access, 59% used only an approved tool set. Published AI-native SDLC visions sidelining UX are critiqued. Action: discover needs, evaluate pre/post launch, confirm before irreversible acts. [E, practitioner-heuristic] https://www.nngroup.com/articles/ai-in-ux-survey-26/ · https://www.nngroup.com/articles/ux-agentic-software-factories/ · https://www.nngroup.com/articles/genai-ux-research-agenda/

### Performance as UX — official
- **P17 — Instrument INP**, longest interaction latency (outliers ignored), input→next paint; replaced FID March 2024; set a performance budget with veto power. Article updated 2025-09-02. [E, official, CONTESTED for pre-2024 FID guidance] https://web.dev/articles/inp · https://web.dev/articles/optimize-inp

### 2026 trend reports — descriptive, not prescriptive
- **P18 — Figma State of the Designer 2026:** 906 designers; 89% work faster, 80% collaborate better, 91% say AI improves designs, 72% use genAI, 36% say profession improving — all self-reported. Blog 2026-02-12. [E, vendor survey, CONTESTED] https://www.figma.com/blog/state-of-the-designer-2026/ · https://www.figma.com/reports/state-of-the-designer-2026/
- **P19 — Figma 2026 web trends:** 3D/immersive, experimental nav, vibrant colour, bold type, dark mode, motion, gamification, neumorphism, retrofuturism, maximalism, collage, neo-brutalism, sustainability + AI trends. Gate against WCAG 2.2 AA (low-contrast neo-brutalism, unmotivated motion). Page has no explicit publication date. [E, vendor forecast, CONTESTED] https://www.figma.com/resource-library/web-design-trends/
- **P20 — Adobe 2026 Creative Trends:** multisensory, surreal silliness, local flavors, authenticity; brand-direction only. No explicit day/month date. [E, vendor forecast, CONTESTED] https://business.adobe.com/resources/creative-trends-report.html
- **P21 — Practitioner pattern:** container queries + atomic decomposition + three-layer tokens (primitive→semantic→component) + semantic HTML/ARIA/keyboard/screen-reader testing in components. Some pages undated; "WCAG 2.1 AA baseline" in such articles is stale. [E, practitioner-heuristic, CONTESTED] https://hiq.se/en/insight/frontend-trends-and-design-patterns-to-watch-in-2026/ · https://uxpilot.ai/blogs/design-system-best-practices · https://figr.design/blog/design-system-guide

---

## 4. Tooling version table (all pins observed 2026-11-27)

Sources are npm `latest`/`dist-tags`, GitHub Releases API / License API, official docs/blogs, MDN/web.dev Baseline. `[E]` throughout.

| Tool | Pinned stable version | Pin evidence | Key observed change | License | Source |
|---|---|---|---|---|---|
| shadcn/ui CLI (`shadcn`) | 4.23.1 | npm latest; tag `shadcn@4.23.1` 2026-11-25; commit `d4f8278…` | v4 adds agent-facing `shadcn/skills`, `--preset`, `--dry-run/--diff/--view`, templates, `--base radix\|base-ui`, `registry:base/font`; `cn` moved to own package (Sep 2026); Trace/Code Block/AI Elements (Oct 2026); ts-morph→v28 patch | MIT | https://registry.npmjs.org/shadcn/latest · https://github.com/shadcn-ui/ui/releases/tag/shadcn%404.23.1 · https://ui.shadcn.com/docs/changelog/2026-03-cli-v4 |
| Tailwind CSS | 4.3.5 (v3 LTS 3.4.19) | npm latest; tag `v4.3.5` 2026-11-06 | Oxide engine, CSS-first `@theme`, oklch P3, container queries, Vite plugin, auto content detection | MIT | https://registry.npmjs.org/tailwindcss/latest · https://github.com/tailwindlabs/tailwindcss/releases/tag/v4.3.5 · https://tailwindcss.com/blog/tailwindcss-v4 |
| React / react-dom | 19.3.1; canary `19.3.0-canary-edae846a-20261125`; **no React 20 stable** | npm latest; tag `v19.3.1` 2026-10-14 | 19.3 stable View Transitions, Fragment Refs, `browser()`, Trusted Types, independent render Transitions; React Foundation under Linux Foundation 2026-02-24 | MIT | https://registry.npmjs.org/react/latest · https://github.com/facebook/react/releases/tag/v19.3.1 · https://react.dev/blog/2026/09/09/react-19-3 · https://react.dev/blog/2026/02/24/the-react-foundation |
| Next.js | 16.4.6 (preview 16.5.0-preview.0; canary 16.5.0-canary.70) | npm latest; tag `v16.4.6` 2026-11-09 | 16.4 Cache Components default in create-next-app, `next upgrade --agent`, lazy compilation, React 19.3; security release 2026-11-03 | MIT | https://registry.npmjs.org/next/latest · https://github.com/vercel/next.js/releases/tag/v16.4.6 · https://nextjs.org/blog/next-16-4 |
| Vite | 8.4.0 | npm latest; tag `v8.4.0` 2026-11-26 | plugin names in errors, `environment.addSafeModule`; default bundler target for Tailwind v4 plugin | MIT | https://registry.npmjs.org/vite/latest · https://github.com/vitejs/vite/releases/tag/v8.4.0 |
| TypeScript | 7.0.2 | npm latest 2026-11-27 | npm latest crossed into 7.x — check UI-library peer ranges | Apache-2.0 | https://registry.npmjs.org/typescript/latest · https://www.typescriptlang.org/ |
| React Router | 8.5.3 | npm latest; tag `react-router@8.5.3` 2026-11-24 | v8 framework/routing layer for Remix-derived stacks | MIT | https://registry.npmjs.org/react-router/latest · https://github.com/remix-run/react-router/releases/tag/react-router%408.5.3 |
| Astro | 7.4.13 (`@astrojs/react` 7.1.9) | npm latest | `shadcn init --template` target; core pinned from npm, not GitHub's integration tag | MIT (npm) / NOASSERTION (GitHub License API) — both reported | https://registry.npmjs.org/astro/latest · https://registry.npmjs.org/%40astrojs%2Freact/latest · https://github.com/withastro/astro |
| Radix UI (representative primitive `@radix-ui/react-dialog`) | 1.3.1 | npm latest; `releases/latest` for radix-ui/primitives = 404 `[G]` | shadcn installs unified Radix; Base UI / React Aria are peer primitives | MIT | https://registry.npmjs.org/%40radix-ui%2Freact-dialog/latest · https://github.com/radix-ui/primitives |
| MUI | 9.6.0 | npm latest; tag `v9.6.0` 2026-11-23 | `unstable_enhanceDensity`, `focusVisible.insetOverrides` | MIT | https://registry.npmjs.org/%40mui%2Fmaterial/latest · https://github.com/mui/material-ui/releases/tag/v9.6.0 |
| Ant Design | 6.7.2 | npm latest; tag `6.7.2` 2026-11-23 | Form/Table patch fixes | MIT | https://registry.npmjs.org/antd/latest · https://github.com/ant-design/ant-design/releases/tag/6.7.2 |
| Chakra UI (`@chakra-ui/react`) | 3.38.0 | npm latest; monorepo tag `@chakra-ui/panda-preset@3.38.0` 2026-11-03 | `NumberInput.Control` overflow fix; Panda-based v3 | MIT | https://registry.npmjs.org/%40chakra-ui%2Freact/latest · https://github.com/chakra-ui/chakra-ui/releases/tag/%40chakra-ui%2Fpanda-preset%403.38.0 |
| Headless UI | 2.2.10 | npm latest; tag `@headlessui/react@v2.2.10` 2026-04-07 | no newer release observed | MIT | https://registry.npmjs.org/%40headlessui%2Freact/latest · https://github.com/tailwindlabs/headlessui/releases/tag/%40headlessui%2Freact%40v2.2.10 |
| GitHub Primer React | 38.47.0 | npm latest; tag `@primer/react@38.47.0` 2026-11-23 | accessibility/token reference implementation | MIT | https://registry.npmjs.org/%40primer%2Freact/latest · https://github.com/primer/react/releases/tag/%40primer%2Freact%4038.47.0 |
| v0 (Vercel) | SaaS — docs `lastUpdated` 2026-11-23 / Figma 2026-11-02; major release 2026-02-03 | official docs | works on existing GitHub repos, branches/PRs, Design Mode, Figma import (paid); defaults Next App Router + Tailwind + shadcn | Proprietary | https://v0.app/docs · https://v0.app/docs/figma.md · https://vercel.com/blog/introducing-the-new-v0 |
| Figma Make | SaaS — code layers in Figma Design open beta (2026-11-27) | official Help Center | prompt-to-app, plan mode/backend on paid, code edit/ZIP/GitHub push; MCP `get_design_context` | Proprietary | https://help.figma.com/hc/en-us/categories/31304285531543-Figma-Make · https://help.figma.com/hc/en-us/articles/42495147242903-Tools-and-example-prompts |
| Lovable | SaaS — no public semver; docs observed 2026-11-27 | official docs | frontend+backend+auth from NL, Git sync; TanStack Start default is competitor-sourced `[G]` | Proprietary | https://docs.lovable.dev/introduction/welcome · https://vercel.com/i/v0-vs-lovable |

**Web-platform CSS capabilities (Baseline status, not versions)** `[E]`: size container queries — Widely available 2025-08 (https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_container_queries); container style queries — Newly available 2026-05 (https://web.dev/blog/baseline-digest-may-2026); CSS Anchor Positioning — Newly available 2026-01 (https://web.dev/blog/web-platform-01-2026); `:has()` — Widely available since 2023-12 (https://developer.mozilla.org/en-US/docs/Web/CSS/:has); same-document View Transitions — Newly available 2025-10-14 (https://web.dev/blog/same-document-view-transitions-are-now-baseline-newly-available); `@scope`, `field-sizing` (Jun 2026), `shape()`, `contrast-color()` — Newly available 2026 (https://web.dev/baseline/2026).

---

## 5. Local coverage and gaps

Evidence from `local-catalog.md`: `skills_list` → 238 skills / 24 categories; 17 core design skills + 5 adjacent; 17 `skill_view` calls succeeded (readiness `available`); `npx skills list` cross-check found only `draw-icons` and `modern-web-guidance` as design-relevant project skills (duplicates); filesystem `find`, `omh mcp list`, `tool_search("figma design file read frames")` → 0 matches. `[E]`

**Strong coverage** `[E]`: design brief/scoping (`omh-frontend`, `claude-design`, `omh-design-orchestration`); one-off artifacts (`claude-design`); 54 real design systems (`popular-web-designs`); icons (`draw-icons`); infographics (`baoyu-infographic`, `omh-image-cards`); generative/motion (`p5js`, `ascii-video`, `manim-video`); accessibility audit (`omh-accessibility-audit`); visual QA (`omh-visual-qa`, `dogfood`); performance budgets (`omh-frontend`, `modern-web-guidance`); award polish (`omh-award-bar-score`, `omh-design-quality-gate`); localization/CJK (`omh-localization-review`); handoff governance (`omh-design-orchestration`, `omh-deliverable-package`, `omh-verification-gate`).

**Confirmed gaps, prioritized** `[E]`:
- **P0 `design-md` absent** — `omh-frontend` and `claude-design` both name it as the DESIGN.md token-spec author/lint/diff/export path; without it no WCAG contrast check, DTCG/Tailwind export, or durable token-spec validation. Highest-leverage single install.
- **P0 Figma MCP not connected** — `mcp__figma__*` absent, no figma entry in `omh mcp list`; frame→DESIGN.md flow cannot execute.
- **P1 no user-research/UX research craft skill** (interviews, usability tests, affinity mapping, personas, journeys).
- **P1 no Storybook/component-library authoring or token-governance skill** (registry adoption covered, authoring not).
- **P1 no screenshot-to-code skill** (screenshots read for fidelity only).
- **P2** `concept-diagrams` and `excalidraw` absent; `generative-widgets` absent (no packaged artifact-serving path); `browser_vision`/`browser_cdp`/`browser_console` not in session tool list so visual-QA self-capture unavailable; no dedicated Lottie/AE-style motion-spec skill.
- **Partial**: brand templates are snapshots with no upstream diff; diagrams fall back to infra-only `architecture-diagram`; `modern-web-guidance` needs outbound network.

**Synthesis note `[I]`:** the local catalog is unusually strong at *judging* surfaces (audit, QA, award scoring) and weak at *discovering what to build* and at *token-spec/tooling plumbing* — the two P0 gaps are exactly where the DTCG P6 practice and the Figma design-to-code tooling in §4 would plug in.

---

## 6. Plan-feed block

### Decision drivers `[E]` (each traceable to §2–§5)
1. Conformance target must be **WCAG 2.2 AA**; WCAG 3 is a draft and FID is obsolete (DP P1/P3/P17).
2. Token exchange should be **DTCG 2025.10 stable**, explicitly not called a W3C standard (DP P6).
3. Accessibility must be built at component source, not bolted on; certified components alone are insufficient (DP P7/P8).
4. Agent-readiness is now a shipping feature of the toolchain: shadcn CLI v4 exposes `shadcn/skills` and `--preset`, and agentic users are a real audience (Tools §1; DP P12/P16).
5. Version floor should be React 19.3.1 / Tailwind 4.3.5 / Next 16.4.6 — **React 20 is not stable** (Tools §1).
6. Local capability is strong on surface production/judgment, weak on token-spec plumbing, Figma ingest, and research craft (Local §5).

### Viable options `[I]` — decision-grounded, not executed
- **A — Minimum viable SOTA uplift:** install `anthropics/skills@frontend-design`, `vercel-labs/agent-skills@web-design-guidelines`, `vercel-labs/agent-skills@vercel-react-best-practices`; keep WCAG 2.2 AA + INP budgets. Rationale: top-3 install-signal skills directly cover aesthetic direction, UI-guideline audit, and React/Next performance.
- **B — Token/spec closure (addresses P0-1):** source or author a `design-md`-equivalent for DESIGN.md lint/diff + DTCG/Tailwind export, using DTCG 2025.10 as the target format. Rationale: closes the explicit dependency named by two installed skills.
- **C — Design-to-code closure (addresses P0-2):** connect Figma MCP (`hermes mcp install figma` or equivalent) before making any frame→tokens claim; alternatively adopt v0/Figma Make SaaS paths if a paid plan is acceptable. Rationale: routing signal exists with no execution path today.
- **D — Critique/polish lane:** add `pbakaus/impeccable@impeccable` (+ optional `critique`/`polish`) and `arvindrk/extract-design-system` for codebase reverse-engineering. Rationale: complements local `omh-design-quality-gate`/`omh-visual-qa` with an external 62-rule slop detector.
- **E — Deep UX-research capability (addresses P1):** add a user-research craft skill (interview/usability-test protocols) to balance strong surface-judgment coverage. Rationale: DP P11 keeps ~5-user testing central in the AI era; local catalog has no such skill.

### Rejected candidates and reasons
- **WCAG 3.0 conformance as a target** — REJECTED `[E]`: still Working Draft 2026-09-10, non-final conformance model (DP P3).
- **FID as responsiveness metric** — REJECTED `[E]`: superseded by INP in March 2024 (DP P17).
- **"75% average metric gains" from usability testing** — REJECTED as evidence `[G]`: unattributed in the retrieved secondary summary (DP P11).
- **React 20 / TypeScript 5.x assumptions** — REJECTED `[E]`: no React 20 stable; npm latest TypeScript is 7.0.2 (Tools §1).
- **`leonxlnx/taste-skill@high-end-visual-design` as a current package id** — REJECTED `[G]`: README says the skill moved to `Leonxlnx/taste-skill-classics`; skills.sh listing is catalog-stale (Eco §7).
- **`shadcn-ui/ui@shadcn` skill via `-g -y` without review** — REJECTED as unqualified `[G]`: source page shows no license captured and the skill contains shell directives — review before install (Eco row 12). Note this is separate from the MIT-licensed `shadcn` CLI 4.23.1 in §4.
- **Composio-curated design skills as ranked SOTA** — REJECTED for ranking `[E]`: no skills.sh install count or install command observed (Eco §53–61).
- **`"WCAG 2.1 AA is baseline"` guidance in 2026 roundups** — REJECTED as stale `[E]` (DP P21).
- **"Accessible components make a service accessible"** — REJECTED `[E]`: explicitly contradicted by GOV.UK (DP P8).

### Risks
- **Install-signal risk `[G]`:** skills.sh counts disagree across surfaces (detail 938.3K/913.6K/476.6K/292.1K vs leaderboard 894.5K/855.5K/451.8K/275.4K vs repo aggregate 186.2K/143.7K/66.3K/46.3K); API is auth-gated. Rankings are detail-page based and should be treated as relative, not absolute.
- **Catalog drift `[G]`:** `leonxlnx/taste-skill` repo layout changed post-indexing; `uizze/uizze` star counts differ (146 skills.sh vs 137 GitHub).
- **Supply-chain risk `[I]`:** global `-g -y` installs bypass prompts; review skill contents (especially shell directives) with the same care as any dependency.
- **Capability risk `[G]`:** visual-QA gates depend on browser-vision/CDP/console tools absent from this session; local PASS claims may be unverifiable.
- **Staleness risk `[I]`:** versions are point-in-time (2026-11-27); TypeScript 7.x peer ranges and Next/Astro integration tags should be re-checked before pinning.
- **Scope risk `[G]`:** no skill was installed and no command executed by any lane — all install guidance remains documented-only.

### Open questions
1. Is DTCG export required in a specific tool (Tokens Studio / Style Dictionary / Terrazzo)? DP P6 lists them but the lane did not test any.
2. Which Figma MCP install path is authorized for this profile, and does the plan include a paid Figma/v0 tier?
3. Will design tokens be authored from scratch or extracted from an existing codebase (favours `extract-design-system`)?
4. Which component primitive base — Radix, Base UI or React Aria — given shadcn v4 supports all three?
5. Does the target product need React Native/Expo (skill #11) or iOS/macOS native (`omh-apple-design`), or is web-only sufficient?
6. Can a user-research skill be sourced with the same evidence standard as the ranked skills.sh entries?

---

## 7. Confidence, contested claims and retrieval gaps

### Confidence by area `[I]`
| Area | Confidence | Basis |
|---|---|---|
| WCAG 2.2 AA baseline, 9 additions, WCAG-EM 2.0 draft | High (official primary sources, dated) | DP P1–P4 |
| DTCG 2025.10 stable status + non-W3C caveat | High (Final CG Reports observed) | DP P6 |
| Version pins (npm/GitHub) | High for entries with both npm + GitHub tag; Medium for Astro license conflict and Radix (no root tag) | Tools §1–§2 |
| Web-platform Baseline statuses | High (MDN/web.dev primary) | Tools §4 |
| Installed local skill inventory | High for 17 opened skills; Medium for full 238-skill categorization | Local |
| Skills install counts / ranking | Medium — source-observed but internally inconsistent across skills.sh surfaces; API gated | Eco §67–78 |
| Vendor trend surveys/forecasts | Low as evidence — self-reported/forecast, descriptive only | DP P18–P20 |
| Install commands | High as documentation, Zero as execution | Eco §16–22 |

### Contested / unverified claims (all explicitly flagged by lanes)
- **WCAG 3.0 readiness** `[G]`: draft, 2026-09-10; do not claim conformance. [DP P3]
- **DTCG "W3C standard"** `[G]`: spec says it is not a W3C Standard and not on the Standards Track. [DP P6]
- **"75% average metric gains"** `[G]`: unattributed secondary claim. [DP P11]
- **Figma/Adobe self-reported percentages and trend forecasts** `[G]`: not measured outcomes; Figma web-trends and Adobe 2026 report carry no explicit publication date. [DP P18–P20]
- **FID as Core Web Vital** `[G]`: obsolete since March 2024. [DP P17]
- **"WCAG 2.1 AA baseline" in 2026 articles** `[G]`: stale. [DP P21]
- **"Accessible components make a service accessible"** `[G]`: rejected by GOV.UK. [DP P8]
- **Lovable defaults to TanStack Start** `[G]`: vendor-secondary (Vercel comparison page), not verified in Lovable docs. [Tools §3]
- **Astro license** `[G]`: npm MIT vs GitHub License API `NOASSERTION` — both recorded, not reconciled. [Tools §1]
- **React 20 stable** `[G]`: does not exist on 2026-11-27. [Tools §1]

### Retrieval gaps / blocked sources
1. **skills.sh API gated** — `authentication_required` (Vercel OIDC bearer token needed); no programmatic cross-check of install counts. [Eco]
2. **skills.sh count discrepancy** — detail vs leaderboard vs repo aggregate figures differ materially; metric behind repo aggregate undocumented. [Eco]
3. **Repo layout changed after indexing** — `leonxlnx/taste-skill` moved `high-end-visual-design` to `Leonxlnx/taste-skill-classics`; skills.sh row is stale. [Eco]
4. **Missing metadata** — license not captured for emilkowalski/skills, arvindrk/extract-design-system, wshobson/agents, shadcn-ui/ui, sleekdotdesign; uizze star mismatch. [Eco]
5. **No skill installed / no command executed** by any lane; install commands are transcribed from pages + documented CLI flags only. [Eco, Local]
6. **Catalog coverage limit** — skills.sh catalog large (8,420 skills in API docs example); only Design & UI topic + named repos checked; other 2026 entrants may exist. [Eco]
7. **`radix-ui/primitives` root release 404** — Radix pinned via representative primitive, not repo-wide. [Tools]
8. **shadcn/ui is CLI + registry**, not a versioned component package; 4.23.1 is the CLI only. [Tools]
9. **Design-to-code vendors publish no semver** — doc `lastUpdated` used as pin; Lovable claim vendor-secondary. [Tools]
10. **Figma MCP unavailable** in this session; `design-md`, `excalidraw`, `generative-widgets`, `concept-diagrams` confirmed absent; browser evidence tools absent. [Local]
11. **Two pages undated** — Figma web-trends and Adobe 2026 report; marked, not inferred. [DP]
12. **DP lane reported no blocked primary sources**; two pages lacked explicit dates as noted. [DP]

### Synthesis integrity statement
No claim in this dossier was invented by this synthesis. Every factual statement is traceable to one of the four lane files via the section anchors above and, for external claims, to a URL that a lane actually observed on 2026-11-27. Inferences are tagged `[I]`, unverified/contested claims `[G]`, and observed evidence `[E]`. This dossier itself is a curation artifact: no source was re-fetched, nothing was installed, and no repository state was changed.
