# SOTA Frontend Tooling & Reference Implementations — version-pinned

**Retrieval date:** 2026-11-27 (all versions and statuses below were fetched on this date)
**Source classes:** npm registry `latest` / `dist-tags` (primary for package versions), GitHub Releases API + GitHub License API (primary for tags, dates, licenses), official product docs and blogs (primary for features), MDN + web.dev (primary for web-platform Baseline status).
**Pin policy:** every version below was observed from a named URL. GitHub entries are pinned to a tag actually returned by `GET /repos/{repo}/releases/latest`; where a release body exposed a commit SHA it is recorded too. No version was inferred from memory.
**As-of caveat:** "latest stable" means the npm `latest` dist-tag on 2026-11-27; preview/canary/backport tags are listed separately where material.

## 1. Version-pinned table — frameworks, build tools, styling

| Tool | Pinned stable version (observed 2026-11-27) | Pin evidence / observed date | What changed recently (source-backed) | License | Official source URLs |
|---|---|---|---|---|---|
| shadcn/ui CLI (`shadcn`) | **4.23.1** | npm `latest` = 4.23.1; GitHub tag `shadcn@4.23.1`, published 2026-11-25; release body exposes commit `d4f82786710ce67a28733c015894782be71c3a4b` | v4 CLI (Mar 2026) added agent-facing `shadcn/skills`, `--preset`, `--dry-run/--diff/--view`, full project templates, `--base radix\|base-ui`, `registry:base` and `registry:font`. Sep 2026 moved `cn` into its own package. Oct 2026 added Trace, Code Block, AI Elements. 4.23.1 patches `ts-morph` to v28 for minimatch advisory GHSA-g3hv-75wg-m249. | MIT (GitHub License API: `LICENSE.md`) | https://github.com/shadcn-ui/ui · https://github.com/shadcn-ui/ui/releases/tag/shadcn%404.23.1 · https://registry.npmjs.org/shadcn/latest · https://ui.shadcn.com/docs/changelog · https://ui.shadcn.com/docs/changelog/2026-03-cli-v4 |
| Tailwind CSS | **4.3.5** (v3 LTS line: 3.4.19) | npm `latest` = 4.3.5; `dist-tags.v3-lts` = 3.4.19; GitHub tag `v4.3.5`, published 2026-11-06 | v4 is a rewrite: Oxide engine, CSS-first config, `@theme` variables, `@property`, `color-mix()` in oklch P3 palette, first-class container queries, first-party Vite plugin, automatic content detection. 4.3.5 fixes canonicalization performance with large `matchVariant` sets and `color-mix()` without interpolation method. | MIT | https://github.com/tailwindlabs/tailwindcss · https://github.com/tailwindlabs/tailwindcss/releases/tag/v4.3.5 · https://registry.npmjs.org/tailwindcss/latest · https://tailwindcss.com/blog/tailwindcss-v4 |
| React (`react`, `react-dom`) | **19.3.1**; canary `19.3.0-canary-edae846a-20261125`; **no React 20 stable exists** on 2026-11-27 | npm `latest` = 19.3.1; GitHub tag `v19.3.1`, published 2026-10-14; npm dist-tags show no `20.x` | React 19.3 (blog 2026-09-09) made View Transitions, Fragment Refs, `browser()` and Trusted Types support stable; independent render Transitions so a slow transition no longer blocks others. React Foundation launched under Linux Foundation 2026-02-24 (governance moved off Meta). 19.3.1 patch: RSC transport protocol improvements. | MIT | https://github.com/facebook/react · https://github.com/facebook/react/releases/tag/v19.3.1 · https://registry.npmjs.org/react/latest · https://react.dev/blog/2026/09/09/react-19-3 · https://react.dev/blog/2026/02/24/the-react-foundation |
| Next.js | **16.4.6**; preview `16.5.0-preview.0`, canary `16.5.0-canary.70` | npm `latest` = 16.4.6; GitHub tag `v16.4.6`, published 2026-11-09 | 16.4 (2026-10-06) recommends Cache Components for every app, enables it by default in `create-next-app`, adds `next upgrade --agent`, lazy compilation, smaller Turbopack output, React 19.3 support. 16.4.6 is a backport/bugfix release (route-handler compression, Turbopack dev GC fixes, create-next-app pins Tailwind 4.3.3); November 2026 security release shipped 2026-11-03. | MIT | https://github.com/vercel/next.js · https://github.com/vercel/next.js/releases/tag/v16.4.6 · https://registry.npmjs.org/next/latest · https://nextjs.org/blog/next-16-4 · https://nextjs.org/blog |
| Vite | **8.4.0** | npm `latest` = 8.4.0; GitHub tag `v8.4.0`, published 2026-11-26 | 8.4.0 adds plugin names in hook/module errors and `environment.addSafeModule`. Vite is the default bundler target for Tailwind v4's first-party plugin and most modern component-library starters. | MIT | https://github.com/vitejs/vite · https://github.com/vitejs/vite/releases/tag/v8.4.0 · https://registry.npmjs.org/vite/latest · https://vite.dev |
| TypeScript | **7.0.2** | npm `latest` = 7.0.2 on 2026-11-27 | Observed npm `latest` has crossed into 7.x; verify each UI library's declared TypeScript peer range before assuming 5.x-era tooling compatibility. | Apache-2.0 | https://registry.npmjs.org/typescript/latest · https://www.typescriptlang.org/ |
| React Router | **8.5.3** | npm `latest` = 8.5.3; GitHub tag `react-router@8.5.3`, published 2026-11-24 | Router v8 line is the framework/routing layer used by TanStack-adjacent and Remix-derived stacks; release notes point to the repo changelog `#v853`. | MIT | https://github.com/remix-run/react-router · https://github.com/remix-run/react-router/releases/tag/react-router%408.5.3 · https://registry.npmjs.org/react-router/latest |
| Astro | **7.4.13** (`@astrojs/react` 7.1.9) | npm `latest` values on 2026-11-27 | Astro is a first-class `shadcn init --template` target; GitHub's "latest release" for the monorepo is an integration tag (`@astrojs/vue@7.1.2`, 2026-10-21), so core version is pinned from npm, not from that tag. | MIT per npm package metadata; GitHub License API returns `NOASSERTION` for the repo — report both, do not silently upgrade the SPDX value. | https://registry.npmjs.org/astro/latest · https://registry.npmjs.org/%40astrojs%2Freact/latest · https://github.com/withastro/astro · https://github.com/withastro/astro/releases/tag/%40astrojs%2Fvue%407.1.2 |

## 2. Version-pinned table — component libraries and headless primitives

| Library | Pinned stable version (observed 2026-11-27) | Pin evidence / observed date | What changed recently (source-backed) | License | Official source URLs |
|---|---|---|---|---|---|
| Radix UI Primitives | **`@radix-ui/react-dialog` 1.3.1** (repo is a versioned monorepo: no single root release tag) | npm `latest` = 1.3.1 on 2026-11-27; GitHub `releases/latest` for `radix-ui/primitives` returned **404** — gap, not guessed | shadcn/ui now installs primitives from a **unified Radix package** and treats Base UI / React Aria as peer primitive systems; Radix remains one of the three supported bases across all eight shadcn styles. | MIT (GitHub License API) | https://github.com/radix-ui/primitives · https://registry.npmjs.org/%40radix-ui%2Freact-dialog/latest · https://ui.shadcn.com/docs/changelog |
| MUI | **9.6.0** | npm `latest` = 9.6.0; GitHub tag `v9.6.0`, published 2026-11-23 | Adds experimental `unstable_enhanceDensity` theme enhancer for consistent adjustable component sizing and `focusVisible.insetOverrides` for focus-visible styling. | MIT | https://github.com/mui/material-ui · https://github.com/mui/material-ui/releases/tag/v9.6.0 · https://registry.npmjs.org/%40mui%2Fmaterial/latest · https://mui.com/material-ui/ |
| Ant Design | **6.7.2** | npm `latest` = 6.7.2; GitHub tag `6.7.2`, published 2026-11-23 | Patch release: Form validation label `undefined` when `name` is `0`, Table `defaultSortOrder` on grouping columns, Table custom filter fixes. | MIT | https://github.com/ant-design/ant-design · https://github.com/ant-design/ant-design/releases/tag/6.7.2 · https://registry.npmjs.org/antd/latest · https://ant.design |
| Chakra UI | **3.38.0** (`@chakra-ui/react`) | npm `latest` = 3.38.0; GitHub monorepo tag `@chakra-ui/panda-preset@3.38.0`, published 2026-11-03 | Patch: `NumberInput.Control` no longer overflows into the label; anchored to root bottom. Chakra is Panda-based in the v3 line. | MIT | https://github.com/chakra-ui/chakra-ui · https://github.com/chakra-ui/chakra-ui/releases/tag/%40chakra-ui%2Fpanda-preset%403.38.0 · https://registry.npmjs.org/%40chakra-ui%2Freact/latest · https://chakra-ui.com/ |
| Headless UI | **2.2.10** | npm `latest` = 2.2.10; GitHub tag `@headlessui/react@v2.2.10`, published 2026-04-07 | No newer release observed at retrieval; still the unstyled React/Vue primitive set from Tailwind Labs. | MIT | https://github.com/tailwindlabs/headlessui · https://github.com/tailwindlabs/headlessui/releases/tag/%40headlessui%2Freact%40v2.2.10 · https://registry.npmjs.org/%40headlessui%2Freact/latest |
| GitHub Primer React | **38.47.0** | npm `latest` = 38.47.0; GitHub tag `@primer/react@38.47.0`, published 2026-11-23 | Actively released design-system implementation; useful as an accessibility/design-token reference rather than a drop-in app kit. | MIT | https://github.com/primer/react · https://github.com/primer/react/releases/tag/%40primer%2Freact%4038.47.0 · https://registry.npmjs.org/%40primer%2Freact/latest |

## 3. Design-to-code tools (SaaS: no public semver; pinned by observed doc/release dates)

| Tool | Observed state / pin | What changed recently (source-backed) | License / access | Official source URLs |
|---|---|---|---|---|
| v0 (Vercel) | Docs pages `lastUpdated: 2026-11-23` (overview) and `2026-11-02` (Figma); major release **2026-02-03** | New v0 works on existing GitHub repos, adds Git branches/PRs, a VS Code-style editor, production-accurate previews, Design Mode, and Figma file/frame import (paid plans). Generated stack defaults to Next.js App Router + Tailwind + shadcn/ui. | Proprietary SaaS; no package license | https://v0.app/docs · https://v0.app/docs/index.md · https://v0.app/docs/figma.md · https://vercel.com/blog/introducing-the-new-v0 |
| Figma Make | Official Help Center category "Figma Make"; code layers in Figma Design in **open beta** (observed 2026-11-27) | Prompt-to-app with attached Figma designs, plan mode and backend on paid plans; edit generated code directly, download a ZIP, or push to GitHub. Figma MCP server exposes `get_design_context` (React + Tailwind output by default) and code-to-design tools. | Proprietary SaaS; no package license | https://help.figma.com/hc/en-us/categories/31304285531543-Figma-Make · https://help.figma.com/hc/en-us/articles/31304412302231-Explore-Figma-Make · https://help.figma.com/hc/en-us/articles/42495147242903-Tools-and-example-prompts · https://help.figma.com/hc/en-us/articles/23870272542231-Get-started-with-Figma-AI |
| Lovable | Official docs observed 2026-11-27; no public semver | Generates frontend + backend + auth from natural language; Git sync to GitHub/GitLab/Bitbucket, workspaces and credit-based plans. Vercel's official comparison page states new Lovable projects default to TanStack Start (from 2026-05-13) — vendor-secondary claim, not verified in Lovable's own docs during this retrieval. | Proprietary SaaS; no package license | https://docs.lovable.dev/introduction/welcome · https://vercel.com/i/v0-vs-lovable |

## 4. CSS platform capabilities (web platform features: pinned to Baseline status, not package versions)

| Capability | Status pinned as of 2026-11-27 | Recent change (source-backed) | Official source URLs |
|---|---|---|---|
| Size container queries (`container-type`, `@container`) | **Baseline Widely available** (reached 2025-08); first Baseline Newly available 2023-02 | MDN now documents size, style, scroll-state and anchored container queries as one module; Tailwind v4 ships first-class container-query APIs. | https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_container_queries · https://web.dev/blog/baseline-digest-aug-2025 · https://web.dev/baseline |
| Container **style** queries | **Baseline Newly available** 2026-05 | Apply styles from a container's custom properties, not only its size; listed among Baseline 2026 features. | https://web.dev/blog/baseline-digest-may-2026 · https://web.dev/baseline/2026 |
| CSS Anchor Positioning (`anchor-name`, `position-area`, `position-try-fallbacks`, `anchor()`) | **Baseline Newly available** 2026-01 (Firefox 147) | Tooltips/menus/popovers can be tethered to anchors in CSS with overflow fallbacks; Interop 2026 continues to target anchor-positioning issues. Spec has Level 1 and Level 2 modules. | https://web.dev/blog/web-platform-01-2026 · https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_anchor_positioning · https://web.dev/blog/interop-2026 |
| `:has()` pseudo-class | **Baseline Widely available** since 2023-12 | MDN records cross-browser availability since December 2023; remains the standard parent/previous-sibling selector. | https://developer.mozilla.org/en-US/docs/Web/CSS/:has |
| Same-document View Transitions (`document.startViewTransition()`, `view-transition-name`, `view-transition-class`) | **Baseline Newly available** 2025-10-14 (Firefox 144) | `:active-view-transition` became Baseline Newly available 2026-01; active view transition types and cross-document transitions are Interop 2026 focus areas, not yet Baseline. React 19.3 exposes `<ViewTransition>`. | https://web.dev/blog/same-document-view-transitions-are-now-baseline-newly-available · https://web.dev/blog/web-platform-01-2026 · https://web.dev/blog/interop-2026 · https://developer.mozilla.org/en-US/docs/Web/API/View_Transitions_API · https://react.dev/blog/2026/09/09/react-19-3 |
| `@scope`, `field-sizing`, `shape()`, `contrast-color()` | **Baseline Newly available** in 2026 (`field-sizing` June 2026) | Listed in Baseline 2026; Tailwind v4 already ships `field-sizing` utilities. | https://web.dev/baseline/2026 · https://web.dev/blog/baseline-digest-jun-2026 · https://tailwindcss.com/blog/tailwindcss-v4 |

## Retrieval gaps and caveats

- `radix-ui/primitives` has no root GitHub release (`releases/latest` returned HTTP 404). Radix is pinned via the npm `latest` version of a representative primitive; the repo itself has no single version tag to cite. Do not present 1.3.1 as a repo-wide Radix version.
- shadcn/ui is a **CLI plus registry**, not a versioned component package. 4.23.1 is the `shadcn` CLI release; individual components ship through the registry and are copied into the consumer's repo. The CLI tag `shadcn@4.23.1` and commit `d4f8278…` were observed; no "shadcn/ui 4.23.1 component library" release exists.
- React 20 was not released on 2026-11-27: npm `latest` is 19.3.1 and the newest canary is still `19.3.0-canary-*`. Do not report React 20 as stable.
- Astro's GitHub License API returns `NOASSERTION` while npm metadata says MIT; both are recorded rather than reconciled by guesswork.
- Design-to-code vendors publish no semver; their "pins" are official doc `lastUpdated` values and dated release posts. Lovable's TanStack Start default comes from a competitor's official page and is flagged as vendor-secondary.
- Baseline status is a web.dev/MDN editorial classification, not a version number. "Newly available" means interoperable across core browsers within 30 months; "Widely available" means 30+ months have passed.
- Licenses were taken from the GitHub License API SPDX field for repositories and from npm `license` metadata for packages; no license was inferred from a README.
- No packages were installed and no repository state was changed while gathering this dossier.

## Source index (all retrieved 2026-11-27)

1. https://registry.npmjs.org/shadcn/latest — shadcn CLI 4.23.1, MIT
2. https://github.com/shadcn-ui/ui/releases/tag/shadcn%404.23.1 — tag + 2026-11-25 date + observed commit
3. https://registry.npmjs.org/tailwindcss/latest — Tailwind 4.3.5, v3-lts 3.4.19, MIT
4. https://github.com/tailwindlabs/tailwindcss/releases/tag/v4.3.5 — tag + 2026-11-06 date + fixes
5. https://registry.npmjs.org/react/latest — React 19.3.1, MIT; dist-tags show canary 19.3.0-canary-edae846a-20261125
6. https://github.com/facebook/react/releases/tag/v19.3.1 — tag + 2026-10-14 date
7. https://registry.npmjs.org/next/latest — Next 16.4.6, MIT; preview 16.5.0-preview.0
8. https://github.com/vercel/next.js/releases/tag/v16.4.6 — tag + 2026-11-09 date + backport notes
9. https://registry.npmjs.org/vite/latest — Vite 8.4.0, MIT
10. https://registry.npmjs.org/typescript/latest — TypeScript 7.0.2, Apache-2.0
11. https://registry.npmjs.org/%40mui%2Fmaterial/latest — MUI 9.6.0, MIT
12. https://registry.npmjs.org/antd/latest — Ant Design 6.7.2, MIT
13. https://registry.npmjs.org/%40chakra-ui%2Freact/latest — Chakra 3.38.0, MIT
14. https://registry.npmjs.org/%40radix-ui%2Freact-dialog/latest — Radix dialog 1.3.1, MIT
15. https://registry.npmjs.org/astro/latest — Astro 7.4.13, MIT
16. https://ui.shadcn.com/docs/changelog/2026-03-cli-v4 — shadcn CLI v4 agent skills/presets/templates
17. https://react.dev/blog/2026/09/09/react-19-3 — React 19.3 feature set
18. https://nextjs.org/blog/next-16-4.md — Next 16.4 feature set, Cache Components default
19. https://v0.app/docs/index.md and https://v0.app/docs/figma.md — v0 docs lastUpdated 2026-11-23 / 2026-11-02
20. https://help.figma.com/hc/en-us/categories/31304285531543-Figma-Make — Figma Make official docs
21. https://docs.lovable.dev/introduction/welcome — Lovable official docs
22. https://developer.mozilla.org/en-US/docs/Web/CSS/:has — Widely available since 2023-12
23. https://web.dev/blog/web-platform-01-2026 — anchor positioning Baseline Newly available 2026-01
24. https://web.dev/blog/same-document-view-transitions-are-now-baseline-newly-available — 2025-10-14
25. https://web.dev/blog/baseline-digest-aug-2025 — container queries Widely available 2025-08
26. https://web.dev/baseline/2026 and https://web.dev/blog/interop-2026 — 2026 CSS features and Interop focus areas
