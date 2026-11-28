# SOTA Toolchain & Decision Table — pinned 2026-11-27

Compressed, end-to-end toolchain layer for the award-tier website system. Every pin below was **observed** on 2026-11-27 in `tools-repos.md` (§1–§4) or the consolidated dossier (§4); none is recalled. Decision rules are marked `[E]` where they restate an observed fact and `[I]` where they are decision-grounding inference from those facts. No boilerplate code is included — this is a selection and governance layer, not a starter scaffold.

Pin date for every row and rule: **2026-11-27**.

---

## 1. Version-pinned toolchain (stable, npm `latest` unless noted)

| Tool | Pinned version | Observed pin evidence | Primary source URL (observed 2026-11-27) |
|---|---|---|---|
| shadcn CLI (`shadcn`) | **4.23.1** | npm `latest` = 4.23.1; GitHub tag `shadcn@4.23.1` 2026-11-25; commit `d4f82786710ce67a28733c015894782be71c3a4b` | https://registry.npmjs.org/shadcn/latest |
| Tailwind CSS | **4.3.5** (v3 LTS 3.4.19) | npm `latest` = 4.3.5; tag `v4.3.5` 2026-11-06 | https://registry.npmjs.org/tailwindcss/latest |
| React / react-dom | **19.3.1** — no React 20 stable | npm `latest` = 19.3.1; tag `v19.3.1` 2026-10-14; canary `19.3.0-canary-edae846a-20261125` | https://registry.npmjs.org/react/latest |
| Next.js | **16.4.6** (preview 16.5.0-preview.0) | npm `latest` = 16.4.6; tag `v16.4.6` 2026-11-09 | https://registry.npmjs.org/next/latest |
| Vite | **8.4.0** | npm `latest` = 8.4.0; tag `v8.4.0` 2026-11-26 | https://registry.npmjs.org/vite/latest |
| TypeScript | **7.0.2** | npm `latest` = 7.0.2 on 2026-11-27 | https://registry.npmjs.org/typescript/latest |
| React Router | **8.5.3** | npm `latest` = 8.5.3; tag `react-router@8.5.3` 2026-11-24 | https://registry.npmjs.org/react-router/latest |
| Astro (`@astrojs/react` 7.1.9) | **7.4.13** | npm `latest` values on 2026-11-27 | https://registry.npmjs.org/astro/latest |
| Radix (representative primitive `@radix-ui/react-dialog`) | **1.3.1** | npm `latest` = 1.3.1; repo `releases/latest` = 404 (gap, not a repo-wide version) | https://registry.npmjs.org/%40radix-ui%2Freact-dialog/latest |
| MUI (`@mui/material`) | **9.6.0** | npm `latest` = 9.6.0; tag `v9.6.0` 2026-11-23 | https://registry.npmjs.org/%40mui%2Fmaterial/latest |
| Ant Design (`antd`) | **6.7.2** | npm `latest` = 6.7.2; tag `6.7.2` 2026-11-23 | https://registry.npmjs.org/antd/latest |
| Chakra UI (`@chakra-ui/react`) | **3.38.0** | npm `latest` = 3.38.0; monorepo tag `@chakra-ui/panda-preset@3.38.0` 2026-11-03 | https://registry.npmjs.org/%40chakra-ui%2Freact/latest |
| Headless UI (`@headlessui/react`) | **2.2.10** | npm `latest` = 2.2.10; tag `@headlessui/react@v2.2.10` 2026-04-07 | https://registry.npmjs.org/%40headlessui%2Freact/latest |
| GitHub Primer React | **38.47.0** | npm `latest` = 38.47.0; tag `@primer/react@38.47.0` 2026-11-23 | https://registry.npmjs.org/%40primer%2Freact/latest |

Corroborating GitHub release/tag sources observed 2026-11-27: https://github.com/shadcn-ui/ui/releases/tag/shadcn%404.23.1 · https://github.com/tailwindlabs/tailwindcss/releases/tag/v4.3.5 · https://github.com/facebook/react/releases/tag/v19.3.1 · https://github.com/vercel/next.js/releases/tag/v16.4.6 · https://github.com/vitejs/vite/releases/tag/v8.4.0 · https://github.com/remix-run/react-router/releases/tag/react-router%408.5.3 · https://github.com/mui/material-ui/releases/tag/v9.6.0 · https://github.com/ant-design/ant-design/releases/tag/6.7.2 · https://github.com/chakra-ui/chakra-ui/releases/tag/%40chakra-ui%2Fpanda-preset%403.38.0 · https://github.com/tailwindlabs/headlessui/releases/tag/%40headlessui%2Freact%40v2.2.10 · https://github.com/primer/react/releases/tag/%40primer%2Freact%4038.47.0

Caveats carried from the source (do not silently "fix"): shadcn/ui is a **CLI plus registry**, not a versioned component package — 4.23.1 pins the CLI only (https://ui.shadcn.com/docs/changelog/2026-03-cli-v4). React 20 had no stable release on 2026-11-27. Astro license is MIT per npm but `NOASSERTION` per GitHub License API — report both (https://github.com/withastro/astro). Radix is pinned via a representative primitive, not a repo-wide tag (https://github.com/radix-ui/primitives).

---

## 2. CSS platform capability status (Baseline, not versions — pinned 2026-11-27)

| Capability | Baseline status | Source URL (observed 2026-11-27) |
|---|---|---|
| Size container queries (`container-type`, `@container`) | Widely available (reached 2025-08) | https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_container_queries · https://web.dev/blog/baseline-digest-aug-2025 |
| Container **style** queries | Newly available 2026-05 | https://web.dev/blog/baseline-digest-may-2026 · https://web.dev/baseline/2026 |
| CSS Anchor Positioning (`anchor-name`, `position-area`, `anchor()`) | Newly available 2026-01 | https://web.dev/blog/web-platform-01-2026 · https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_anchor_positioning |
| `:has()` pseudo-class | Widely available since 2023-12 | https://developer.mozilla.org/en-US/docs/Web/CSS/:has |
| Same-document View Transitions (`view-transition-name`, `<ViewTransition>`) | Newly available 2025-10-14 | https://web.dev/blog/same-document-view-transitions-are-now-baseline-newly-available · https://react.dev/blog/2026/09/09/react-19-3 |
| `@scope`, `field-sizing` (Jun 2026), `shape()`, `contrast-color()` | Newly available 2026 | https://web.dev/blog/baseline-digest-jun-2026 |

Baseline is an editorial classification, not a version; "Newly" = interoperable within 30 months, "Widely" = 30+ months (https://web.dev/baseline).

---

## 3. Design-to-code paths (SaaS, no public semver — pinned by doc dates, 2026-11-27)

| Path | Observed pin | Observed capability | Source URL |
|---|---|---|---|
| v0 (Vercel) | docs `lastUpdated` 2026-11-23 / Figma 2026-11-02; major release 2026-02-03 | Works on existing GitHub repos, branches/PRs, Design Mode, Figma import (paid); generated stack defaults to Next App Router + Tailwind + shadcn/ui | https://v0.app/docs · https://v0.app/docs/figma.md · https://vercel.com/blog/introducing-the-new-v0 |
| Figma Make | code layers in Figma Design open beta (observed 2026-11-27) | Prompt-to-app from attached Figma designs, plan mode/backend on paid, edit code / ZIP / GitHub push; MCP `get_design_context` yields React + Tailwind | https://help.figma.com/hc/en-us/categories/31304285531543-Figma-Make · https://help.figma.com/hc/en-us/articles/42495147242903-Tools-and-example-prompts |
| Lovable | no public semver; docs observed 2026-11-27 | Frontend + backend + auth from natural language, Git sync; TanStack Start default is vendor-secondary (Vercel comparison page), not verified in Lovable docs | https://docs.lovable.dev/introduction/welcome · https://vercel.com/i/v0-vs-lovable |

---

## 4. Decision rules (each source-backed, pin 2026-11-27)

**D1 — Primitive base: Radix vs Base UI vs React Aria.** `[E]` shadcn CLI v4 exposes `--base radix|base-ui`; Radix ships as a unified package and is the base across all eight shadcn styles; Base UI and React Aria are treated as peer primitive systems (https://ui.shadcn.com/docs/changelog/2026-03-cli-v4; https://github.com/radix-ui/primitives). `[I]` Default to **Radix 1.3.1** for shadcn-based work (broadest style coverage); choose **Base UI** only when starting a greenfield shadcn v4 project that explicitly opts in via `--base base-ui`; reach for **React Aria** when behavior-only accessibility primitives are needed outside the shadcn registry. Do not claim a repo-wide Radix version — `releases/latest` 404 is a source gap (https://registry.npmjs.org/%40radix-ui%2Freact-dialog/latest). Pin: 2026-11-27.

**D2 — Design-to-code path selection.** `[E]` v0 defaults to Next App Router + Tailwind + shadcn/ui and works on existing repos (https://v0.app/docs); Figma Make is prompt-to-app from Figma attachments with MCP design context (https://help.figma.com/hc/en-us/categories/31304285531543-Figma-Make); Lovable generates frontend + backend + auth from natural language (https://docs.lovable.dev/introduction/welcome). `[I]` Choose **v0** when the target is this pinned Next/Tailwind/shadcn stack or repo-native iteration; **Figma Make** when the source of truth is authored Figma frames and MCP ingest is available; **Lovable** when backend/auth scaffolding matters more than stack fidelity. Treat Lovable's TanStack Start default as vendor-secondary until verified (https://vercel.com/i/v0-vs-lovable). Pin: 2026-11-27.

**D3 — CSS native vs library.** `[E]` Size container queries and `:has()` are Widely available; style queries, anchor positioning and same-document View Transitions are Newly available (https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_container_queries; https://developer.mozilla.org/en-US/docs/Web/CSS/:has; https://web.dev/blog/web-platform-01-2026; https://web.dev/blog/same-document-view-transitions-are-now-baseline-newly-available); Tailwind 4.3.5 ships first-class container-query APIs (https://tailwindcss.com/blog/tailwindcss-v4); React 19.3 exposes `<ViewTransition>` (https://react.dev/blog/2026/09/09/react-19-3). `[I]` Use **native CSS** for layout/layout-parent selection/visual state (container queries, `:has()`, transitions) with a fallback plan for the Newly-available features; use a **headless library** (Radix or Headless UI 2.2.10) for behavior CSS cannot express — focus management, keyboard interaction, ARIA wiring (https://registry.npmjs.org/%40headlessui%2Freact/latest). Never make a Newly-available feature the sole mechanism for a critical interaction. Pin: 2026-11-27.

**D4 — Framework/build choice.** `[E]` Next 16.4.6 makes Cache Components default in `create-next-app` and supports React 19.3 (https://nextjs.org/blog/next-16-4); Vite 8.4.0 is the default bundler target for Tailwind v4's first-party plugin (https://vite.dev); Astro is a first-class `shadcn init --template` target (https://registry.npmjs.org/astro/latest); React Router 8.5.3 is the v8 routing layer for Remix-derived stacks (https://github.com/remix-run/react-router/releases/tag/react-router%408.5.3). `[I]` Pick **Next** for RSC/server-rendered apps wanting agent upgrade tooling; **Vite + React Router** for client-rendered SPAs; **Astro** for content-first sites that still need shadcn components. Pin: 2026-11-27.

**D5 — shadcn is CLI+registry, not a component package.** `[E]` 4.23.1 pins the `shadcn` CLI; components ship through the registry and are copied into the consumer's repo; v4 adds `shadcn/skills`, `--preset`, `--dry-run/--diff/--view`, templates, `--base radix|base-ui`, `registry:base`/`registry:font` (https://github.com/shadcn-ui/ui/releases/tag/shadcn%404.23.1; https://ui.shadcn.com/docs/changelog/2026-03-cli-v4). `[I]` Treat the CLI version as a build-tool pin and audit individual registry components separately; do not report a "shadcn/ui component library 4.23.1." Pin: 2026-11-27.

**D6 — Full design-system kit vs headless primitives.** `[E]` MUI 9.6.0 adds density/focus-visible theming (https://github.com/mui/material-ui/releases/tag/v9.6.0), Ant Design 6.7.2 is a Form/Table patch line (https://github.com/ant-design/ant-design/releases/tag/6.7.2), Chakra 3.38.0 is Panda-based (https://github.com/chakra-ui/chakra-ui/releases/tag/%40chakra-ui%2Fpanda-preset%403.38.0), Primer React 38.47.0 is an accessibility/token reference implementation (https://github.com/primer/react/releases/tag/%40primer%2Freact%4038.47.0). `[I]` Use **MUI/Ant/Chakra** for batteries-included product UI where their opinionated styling is acceptable; use **Primer React** as an accessibility/token reference, not a drop-in app kit; use **headless primitives** when a bespoke visual system must be preserved. Pin: 2026-11-27.

**D7 — React/TypeScript version floors.** `[E]` React 20 has no stable release; npm `latest` is 19.3.1 and newest canary is 19.3.0-canary-* (https://registry.npmjs.org/react/latest); npm TypeScript `latest` crossed into 7.x at 7.0.2 (https://registry.npmjs.org/typescript/latest). `[I]` Pin React 19.3.1 and do not plan around React 20; before adopting TypeScript 7.0.2, verify each UI library's declared TypeScript peer range rather than assuming 5.x-era compatibility. Pin: 2026-11-27.

---

## 5. Retrieval gaps to carry forward (no guesswork)

- `radix-ui/primitives` root GitHub release = 404; Radix pinned via representative primitive only (https://github.com/radix-ui/primitives).
- Astro license MIT (npm) vs `NOASSERTION` (GitHub) — report both (https://github.com/withastro/astro).
- Design-to-code vendors publish no semver; pins are doc `lastUpdated` and dated release posts.
- Lovable TanStack Start default is vendor-secondary, unverified in Lovable docs (https://vercel.com/i/v0-vs-lovable).
- Version pins are point-in-time; re-check TypeScript 7.x peer ranges and integration tags before re-pinning.
