# Canonical v3 merge synthesis — taste / impeccable / MWG → god-tier-website

Compiled 2026-11-28. Inputs: `impeccable.md` (I1–I8), `design-taste.md` (rows 1–12), `modern-web-guidance.md` (57 rules, F1–F17), and canonical `SKILL.md` v2 (C1–C64, R1–R21, D1–D7, Q1–Q8, 44-row registry + 11 creative-web rows, v2 dedup ledger). This file is a paste-ready proposal; it does **not** edit `SKILL.md`.

Three conflict rules govern every decision below:
1. **A brief wins over taste defaults.** An authorized brief overrides any inferred dial, preset, palette or mode default. Where taste v1.5 and v2.2 contradict, the shipped v2.2 body is the default and the brief may tighten it — never the reverse.
2. **No dependency where native CSS suffices.** Native CSS recipes are issued with inline fallbacks and no library. A package is named only when the brief identifies that ecosystem (identity), never as a dependency for its own sake. Build-time scripts (`draw.mjs`, `inspect.mjs`) are deferred, not issued as rules.
3. **A visual capability must earn payload.** New visual rules add no third-party runtime; heavy effects stay under C48/C49/C50 and Q2/Q7. Every Newly/Limited feature carries a static fallback so its cost is explicit.

---

## 1. Paste-ready rule block (C65–C95)

One authoritative sentence per capability, no duplicate text against C1–C64 or against each other. `[src: …]` tags point to §8; they are provenance, not rule text.

1. C65 — Classify each surface by visitor-success mode — Persuade and Experience earn full-commitment, bold, distinct work, Operate and Read earn precision, restraint and familiar patterns — and persist that classification in the surface brief before any aesthetic choice. [src: I1, 2026-11-28]
2. C66 — Route every frontend request through one named intent-verb vocabulary spanning Build, Evaluate, Refine, Enhance, Fix and Iterate before any edit, with a context-aware no-argument menu and deprecated aliases. [src: I2, 2026-11-28]
3. C67 — At session start load durable PRODUCT.md truth, a DESIGN.md section map and the surface brief into the working set, treat a missing DESIGN.md as evidence-poor rather than greenfield, and never repair drift or run init as a side effect of an unrelated design task. [src: I3, 2026-11-28]
4. C68 — Before code, infer and state in one line the page kind, audience, vibe language and leaning system from brief signals, ask at most one clarifying question only when that read genuinely diverges, and let the authorized brief override every inferred default. [src: taste 1, V1 2026-05-25 / V2 2026-10-26 / S1 2026-11-28]
5. C69 — Set three named 1–10 globals — DESIGN_VARIANCE, MOTION_INTENSITY and VISUAL_DENSITY — from the brief or a use-case preset, gate every layout, motion and density decision on them, never invent aliases, and let an explicit brief requirement override any preset value. [src: taste 2, V1 2026-05-25]
6. C70 — Fill "something that belongs to the subject becomes the device the direction calls for" from a subject inventory and reject any sentence that still works when the nearest competitor is substituted. [src: taste 4, V2 2026-10-26]
7. C71 — When the brief reads as Microsoft, Google, IBM, Shopify, GitHub or UK public sector, install the official system package — Fluent, Material, Carbon, Polaris, Primer or GOV.UK, plus Atlassian and USWDS — never hand-roll its CSS, and allow exactly one system per project. [src: taste 5, V1 2026-05-25]
8. C72 — Proactively override named model biases with stated override paths — anti-center hero above variance four, anti-purple or lila, colour and shape consistency locks, a section-layout-repetition ban — and repay any removed ornament with scale, full content and subject-specific pictures rather than restraint. [src: taste 11, V1 2026-05-25 / V2 2026-10-26]
9. C73 — For a new web palette generate colour roles in OKLCH so lightness and chroma adjust predictably, choose hue from product meaning, map primitives to semantic tokens and verify AA contrast, generate tints with `color-mix(in oklab, …)` rather than raw lightness edits because browsers lack gamut mapping, use `contrast-color()` for readable text on dynamic backgrounds, add forced-colors token fallbacks, and declare no new dependency because every step is native CSS. [src: I4 2026-11-28 + MWG F15 2026-11-28]
10. C74 — Treat dark as a first-class mode by choosing one token strategy, keeping hierarchy and brand parity in both modes, avoiding pure black and pure white, respecting `prefers-color-scheme`, declaring `color-scheme` so UA scrollbars, form controls and canvas match the theme, and opening the page in both modes before finishing. [src: taste 10, V1 2026-05-25 + MWG F15.3 2026-11-28]
11. C75 — Before every UI edit enforce a named refuse list that bans a one-sided bar on a rounded box, gradient text, glass or blur as default decoration, nested cards, the hero-metric template, kicker or eyebrow labels, serif-as-premium shortcuts, a yellow-cream ground with terracotta or rust, rows of three identical icon feature cards and em-dashes beyond four per page, readmitting a default only when the brief earns it and treating a total em-dash ban only as a brief-level tightening. [src: I6 2026-11-28 + taste 8 V1/V2]
12. C76 — Define one semantic stacking scale in the order dropdown → sticky → modal-backdrop → modal → toast → tooltip and ban arbitrary values such as `999` or `9999`. [src: I5, commit 9ffd321 2026-05-28] [G: literal rule absent from HEAD v4.11.1 SKILL.md — re-verify against a pinned release before binding]
13. C77 — Animate accordions and menus to auto or max-content with `interpolate-size` or `calc-size()` instead of max-height hacks, keep one end a fixed length, and wrap `calc-size()` in `@supports` behind a static sizing fallback. [src: MWG F1, 2026-11-28]
14. C78 — Size components from their own available width with `@container`, vary layout by child presence and descendant state with `:has()`, react higher-order density and theme tokens through `@container style()`, scale internal spacing and type with container query units, and ship a selector or viewport-unit default before the modern override. [src: MWG F2 + F16.2, 2026-11-28]
15. C79 — Move tab underlines, tether dropdowns and popovers, and flip tooltip arrows with anchor positioning so overlays flip at viewport edges, falling back to a static active-tab border, a manual overlay or a hidden arrow where anchor support is absent. [src: MWG F3, 2026-11-28]
16. C80 — Animate DOM insertion and removal, `display:none` toggles, and dialog or popover entry into and out of the top layer with `@starting-style` plus `allow-discrete` and `overlay`, letting unsupported browsers show and hide instantly while still honoring reduced motion. [src: MWG F4, 2026-11-28]
17. C81 — Choreograph view transitions beyond the base rule with same-document morph of persisting elements, cross-document transitions started only after critical CSS and JS are parsed, directional forward and back classes and subtree scoping, plain navigation as the fallback, and C56 detection for the contested cross-document Firefox case. [src: MWG F5, 2026-11-28]
18. C82 — Drive scroll reveals, parallax depth, scrollytelling, progress bars, snap-state sync and sticky stuck-state from `view()` and `scroll()` timelines, `scrollsnapchange` and scroll-state queries, keeping every scrubbed property on transform and opacity and supplying a static or IntersectionObserver fallback. [src: MWG F6, 2026-11-28]
19. C83 — Use native `<dialog>` for modal and non-modal overlays to get semantics, focus handling, top layer and Esc for free, toggle them with `commandfor` and `command` invokers, close them with `closedby` plus a JS hit-test fallback, and contain background scroll with `overscroll-behavior` as progressive enhancement. [src: MWG F7, 2026-11-28]
20. C84 — Build forms on correct `autocomplete`, `type` and `inputmode` values, theme `:autofill` fields, tint native controls with `accent-color` behind an `@supports not` custom fallback, and sync `aria-invalid` with the visual `:user-invalid` state so errors are announced only after interaction. [src: MWG F8, 2026-11-28]
21. C85 — Parameterize one CSS mask icon system with `currentColor` and inheritable tokens while keeping decorative icons hidden from assistive tech, theme browser-generated UI including scrollbars with `scrollbar-color` and `scrollbar-width`, `::selection` and form controls, and keep scrollbars legible under forced-colors because native CSS suffices and no widget dependency is needed. [src: MWG F9 + F10, 2026-11-28]
22. C86 — Keep a semantic `<table>` with sticky headers and a stacked small-screen presentation rather than a div-based table, and progressively enhance it with clickable column-header sorting while keeping it readable without JavaScript. [src: MWG F11, 2026-11-28]
23. C87 — Honor OS text scale with relative units and the `text-scale` meta without overriding root font size when opted in, add arrow-key focus only to composite widgets using live geometry, hide content with `<details>` or `hidden="until-found"` so find-in-page and deep links still reach it, and keep truncated text in the DOM while revealing the full value visually. [src: MWG F12, 2026-11-28]
24. C88 — Keep the Q2 budget but attribute poor INP with Event Timing and Long Animation Frames entries, yield long synchronous work with `scheduler.yield()` and a `setTimeout` fallback, set `fetchpriority="high"` on the LCP image, and suspend off-screen canvas rAF and polling with `content-visibility` or IntersectionObserver. [src: MWG F13 + F14, 2026-11-28]
25. C89 — Use unitless line-height and `clamp(rem, rem+vw, rem)` for type that survives 200% zoom and 320px reflow, use `text-box` and `text-fit` for equal-width headline lines with a tight line-height no-op fallback, and use `text-wrap` `balance` on headings and `pretty` on short paragraphs deliberately. [src: MWG F16.1/.3/.4, 2026-11-28]
26. C90 — Specify gradient and `color-mix()` interpolation with `in oklab` or `in oklch` behind `@supports`, clip organic shapes with `mask-image` rather than geometric `clip-path`, combine masks for notches while keeping text outside the mask, fade teasers with a gradient mask rather than a translucent overlay, and animate `translate`, `rotate` and `scale` individually. [src: MWG F17, 2026-11-28]
27. C91 — For visual iteration pick elements in the running browser, generate distinct variants hot-swapped through the dev server's HMR, and accept, discard or steer them against a durable session journal while preserving incumbent identity until the user states redesign intent. [src: I7, 2026-11-28]
28. C92 — Verify rendered work with one shot per batched look at the sizes it ships at, run the contrast, spacing, type and state checks together against that single render, and fix everything one look shows before capturing again. [src: I8, 2026-11-28]
29. C93 — At 1440, 768 and 390 screenshot the built page and critique only the pictures with a 14-pass rubric and Awwwards weights, fix the top three findings, re-inspect and repeat at most three rounds. [src: taste 6, V2 2026-10-26]
30. C94 — Audit every visible string before shipping so invented customers, quotes, reviews, logos, statistics, generic names, fake-perfect numbers and filler verbs are deleted or replaced with brief-sourced facts, with sample content listed for client confirmation and never presented as proof. [src: taste 9, S1 2026-11-28 / V1 / V2]
31. C95 — Detect greenfield, preserve or overhaul mode first, audit the existing brand tokens, IA, content and SEO baseline before touching anything, preserve slugs, nav labels, form names and analytics events, modernise in the risk order type, spacing, colour, motion, recomposition, replacement, and prove the result with before and after screenshots at every width. [src: taste 12, V1 2026-05-25 / V2 2026-10-26]

---

## 2. Phase map — v3 additions (ID-only)

New capabilities enter the same six phases; rule text lives once in §1. Extends the v2 Creative-web phase map.

| Phase | New rule IDs (reference only) |
|---|---|
| 1 DISCOVER | C65, C66, C67, C68, C95 |
| 2 DECIDE | C69, C70, C71, C72, C95 |
| 3 DESIGN | C73, C74, C75, C76, C78, C85, C89, C90 |
| 4 BUILD | C77, C78, C79, C80, C81, C82, C83, C84, C85, C86, C87, C88, C89, C90, C91, C92 |
| 5 GATE | C75, C81, C91, C92, C93, C94 |
| 6 SHIP | none — carry Q9 content-integrity evidence and the source pins into the Ship Package |

---

## 3. Registry rows — changes only

All three source ids already exist in the canonical registry. **Zero new source ids are invented**; the three existing rows have their Rule column extended. Install commands are unchanged and documented-only (never executed).

| Source skill id | Phase | Rule (was → now) | Documented install command |
|---|---|---|---|
| `pbakaus/impeccable@impeccable` | DECIDE / BUILD / GATE | C2, C28 → **C2, C28, C65, C66, C67, C73, C75, C76, C91, C92** | `npx skills add pbakaus/impeccable@impeccable` |
| `leonxlnx/taste-skill@design-taste-frontend` | DISCOVER / DECIDE / DESIGN / GATE | C1, C10, C29, C30 → **C1, C10, C29, C30, C68, C69, C70, C71, C72, C74, C75, C93, C94, C95** | `npx skills add leonxlnx/taste-skill@design-taste-frontend` |
| `modern-web-guidance` | DESIGN / BUILD / GATE | C20 → **C20, C73, C74, C77, C78, C79, C80, C81, C82, C83, C84, C85, C86, C87, C88, C89, C90** | `omh install --full` |

Unchanged rows (`pbakaus/impeccable@critique` → C28; `@polish` → C29, Q3; `leonxlnx/taste-skill@high-end-visual-design` → C1; `anthropics/skills@frontend-design` → C1, C2) are not touched. Total canonical registry rows remain **55** (44 base + 11 creative-web), with 3 rows extended.

---

## 4. Pins — new rows for the version-pins table

Dated point-in-time pins; each row carries its own dated source. The two taste commits are both recorded because their bodies contradict (see §6 gaps 6–10); v2.2 is the shipped body, v1.5 is provenance only.

| Component | Pin | Date / status | Source URL |
|---|---|---|---|
| impeccable | v4.11.1 (HEAD `SKILL.md` `version: 4.11.1`) | retrieved 2026-11-28 | https://www.skills.sh/pbakaus/impeccable/impeccable ; https://raw.githubusercontent.com/pbakaus/impeccable/HEAD/.agents/skills/impeccable/SKILL.md |
| impeccable semantic z-index (C76) | commit `9ffd3211d554783a010273fe0a34239f5df51fcb` | 2026-05-28; **absent from HEAD v4.11.1** [G] | https://github.com/pbakaus/impeccable/commit/9ffd3211d554783a010273fe0a34239f5df51fcb |
| design-taste-frontend (shipped body) | v2.2, commit `e96625ecb815` | 2026-10-26 | https://raw.githubusercontent.com/leonxlnx/taste-skill/e96625ecb815/skills/taste-skill/SKILL.md |
| design-taste-frontend (provenance) | v1.5, commit `56f8305988da` | 2026-05-25 | https://raw.githubusercontent.com/leonxlnx/taste-skill/56f8305988da/skills/taste-skill/SKILL.md |
| modern-web-guidance catalog | 210 live ids; retrieve command `npx -y modern-web-guidance@latest list --json` | retrieved 2026-11-28 | installed catalog; four gated volatile ids excluded (§6 gap 16) |

Install counts (impeccable 438.9K vs brief 439.4K; taste 836.4K vs brief 833.8K) are [C] directional and are **not** pins or claims.

---

## 5. Gate rows — Q9 (added because Q1–Q8 leave a real verification hole)

Q1–Q8 cover accessibility, CWV, visual polish, slop, motion, award score, GPU/shader integrity and motion fidelity. None verifies **content integrity, dual-mode parity or named refuse-list absence**. Q9 is added for exactly that gap; it adds no field-CWV or screen-reader claim and needs only observed evidence.

| Gate | Dimension | Canonical capability | Measurable bar |
|---|---|---|---|
| Q9 | Content integrity & brief fidelity | C74, C75, C94 gate | 0 fabricated customers, quotes, reviews, logos, statistics, generic names, fake-perfect numbers or filler verbs in visible strings (every visible string traces to brief-sourced facts, with sample content flagged for confirmation and never presented as proof); none of the C75 named refuse-list devices present unless the pinned brief earns it; dark mode opened with hierarchy and brand parity verified in both modes. UNVERIFIED blocks PASS exactly as for Q1–Q8. |

Q9 does not overlap Q4 (slop *tells* detector) — it checks fabricated *entities and figures*, enumerated refuse devices and dual-mode parity, none of which Q4 measures. It does not overlap Q1 (contrast/reflow) — it checks content truthfulness and mode parity, not conformance metrics.

---

## 6. Gap ledger — exhaustive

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

---

## 7. Dedupe table — every candidate accounted for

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

---

## 8. Source-to-rule map (dated)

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

---

## 9. Counts

| Item | Count |
|---|---|
| New rules | **31** (C65–C95, contiguous) |
| Registry rows | **0 new**, **3 extended**, 55 total |
| Pins | **5** new rows in the version-pins table |
| Gates | **1** new (Q9; Q1–Q8 unchanged → 9 total) |
| Gaps | **24** in the exhaustive ledger |
| Source candidates reconciled | **77** (8 impeccable + 12 taste + 57 MWG) |
| Dropped overlaps | **2** (taste 3 → C8/build; taste 7 → Q1/Q3/Q4/build) |

---

## 10. Conflict-rule decision log

- **Brief wins over taste defaults.** C68/C69/C72/C75 carry explicit brief-precedence or brief-tightening language. The four v1/v2 contradictions are resolved in §6 gaps 7–10 using the shipped v2.2 defaults. No taste default is promoted over an authorized brief.
- **No dependency where native CSS suffices.** C77–C90 are native CSS with inline static fallbacks and no library. C73 is native CSS colour; C71 names a package only when the brief identifies that ecosystem. `draw.mjs` and `inspect.mjs` are deferred (gaps 11–12) rather than smuggled in as rules.
- **Visual capability must earn payload.** No new third-party runtime is introduced. Heavy effects remain under C48/C49/C50 and Q2/Q7; every Newly/Limited feature in C77–C90 declares a fallback so its cost is visible. Q9 adds no field-CWV or screen-reader claim.

## VERIFY output (Python check, pasted verbatim)

Checks run against `SKILL.md` v2 (C1–C64) and the §1 block (C65–C95): proposed ids unique and contiguous, no proposed sentence equal to any existing C1–C64 sentence (tags stripped, whitespace/case normalised), no two proposed sentences equal to each other, and no raw tag-included equality against existing rules.

```
existing C1-C64 rules parsed: 64
proposed C65-C95 rules parsed: 31
proposed ids unique: True
proposed ids contiguous C65..C95: True
proposed sentences equal to a C1-C64 sentence: 0
duplicate sentences within proposed set: 0
raw (with tags) equality vs C1-C64: 0
ALL CHECKS PASSED
```

HANDOFF: The canonical v3 merge set is paste-ready at `Work/god-tier-website/research/taste-merge/synthesis.md`: 31 deduped rules C65–C95, a six-phase map, 3 extended registry rows (no invented ids), 5 dated pins, one new gate Q9, an exhaustive 24-row gap ledger, and a dedupe table reconciling all 77 source candidates with 2 dropped overlaps. The only binding caveat is C76 (semantic z-index), whose literal rule is dated 2026-05-28 but absent from HEAD v4.11.1; it is issued with a `[G]` flag and must be re-verified against a pinned release before it is treated as current.
