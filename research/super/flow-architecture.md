# One end-to-end octopus flow — award-tier website system

Single spine, six phases only: **DISCOVER → DECIDE → DESIGN → BUILD → GATE → SHIP**. Each phase is one tentacle reaching exactly one canonical capability; no capability is used twice. Each phase emits one named handoff artifact that is the next phase's entry gate, so the chain never breaks. The system emits rules and decisions only — never boilerplate code (global rule at the end).

Grounding pins (observed 2026-11-27): WCAG 2.2 AA is the sole stable conformance target (WCAG 3 is a draft; FID is obsolete — use INP); DTCG 2025.10 is the stable token exchange format but explicitly not a W3C Standard; stack floor React 19.3.1 / Tailwind 4.3.5 / Next 16.4.6 / shadcn CLI 4.23.1; semantic HTML first with progressive enhancement. Vendor percentages, "75% average metric gains", and "WCAG 3 alignment" are contested — flag, never assert.

---

## 1 — DISCOVER

**Purpose:** Scope the website problem, identify users and needs, and compose the specialist lanes into one executor-neutral brief. Establish *what* is being built and for whom before any aesthetic or technical choice.

**Input from prior phase:** None (root phase). Trigger = an authorized problem statement; if none exists, stop and ask rather than invent scope.

**Connector (used once):** `omh-design-orchestration` — canonical capability **Design brief & orchestration**: scope the problem, compose the lanes, emit one executor-neutral handoff.

**Exact actions:**
1. Restate the problem, audience, and success context; mark every unverified claim `[G]` and every observed fact `[E]`.
2. Derive needs via interviews/personas/journeys or the nearest available validation path (no UX-research craft skill is installed — see failure mode).
3. Enumerate the specialist lanes the build will need (aesthetics, tokens, iconography, motion, build, QA, ship) and name which lane owns each decision.
4. Emit the **Design Brief**: problem, users, scope boundary, named lanes, and the executor-neutral handoff. No visual or stack decisions yet.

**Entry gate:** Authorized problem statement present; no phase-1 action may begin on an unconfirmed scope.

**Exit gate:** Design Brief contains a named user set, an explicit scope boundary, and a lane-ownership map; zero unresolved `[G]` items that change scope.

**Failure mode:** Research craft gap — no dedicated UX-research skill exists; nearest path is `omh-product-discovery-validation` (business validation, not user research). If needs cannot be grounded, mark the brief `BLOCKED: research` and stop rather than fabricate personas.

**Handoff → DECIDE:** the accepted **Design Brief**.

---

## 2 — DECIDE

**Purpose:** Convert the brief into a locked set of decisions — aesthetic direction, token format, stack/component base, and contested-claim stance — so DESIGN has no open choices.

**Input from prior phase:** The accepted Design Brief (users, scope, lanes).

**Connector (used once):** `anthropics/skills@frontend-design` — canonical capability **Aesthetic direction**: pick an explicit aesthetic direction before writing UI and reject generic AI styling.

**Exact actions:**
1. Choose one explicit aesthetic direction and record why it fits the users; reject default "AI-looking" styling up front (award-rules R19–R21: trends are a menu, not evidence; gate each against WCAG 2.2 AA).
2. Lock token exchange = DTCG 2025.10 stable, labelled "not a W3C Standard" (R6).
3. Lock conformance = WCAG 2.2 AA, built at source (R1, R7); reject WCAG 3 conformance, FID, and "WCAG 2.1 baseline" (R3, R17, R21).
4. Select stack and component base from the tooling decision table: React 19.3.1 / Tailwind 4.3.5 / Next 16.4.6 (Vite 8.4.0 for SPA, Astro 7.4.13 for content-first), shadcn CLI 4.23.1 + Radix 1.3.1 default (D1–D7). No React 20.
5. Mark every contested input `[CONTESTED]` and exclude it from binding decisions (award-rules contested summary).
6. Emit the **Decision Manifest**: aesthetic direction, token format, conformance target, stack pins, component base, contested exclusions.

**Entry gate:** Design Brief accepted with scope and lanes; no decision may be locked that contradicts the brief.

**Exit gate:** All five decision classes locked with rationale; zero `[CONTESTED]` items treated as settled; stack pins match tooling-recipe observed values.

**Failure mode:** Premature consensus on a vendor trend or draft standard. If no authoritative source supports a choice, mark it `OPEN` and exclude it from the manifest rather than guessing; do not cite unattributed percentages.

**Handoff → DESIGN:** the locked **Decision Manifest**.

---

## 3 — DESIGN

**Purpose:** Author the single DESIGN.md contract that all code must obey — token taxonomy, icon DNA, motion intent, and component inventory — translating decisions into an enforceable spec.

**Input from prior phase:** The locked Decision Manifest (direction, DTCG tokens, conformance, stack, base).

**Connector (used once):** `omh-frontend` — canonical capability **Design-system authoring (DESIGN.md contract)**: author and maintain one DESIGN.md token/component contract that code must obey.

**Exact actions:**
1. Define a three-layer token taxonomy (primitive → semantic → component) per R21; primitive→semantic→component names only, no magic values downstream.
2. Lint every color token for WCAG 2.2 AA contrast (≥4.5:1 body, ≥3:1 large text/UI) and record the ratios; declare the token format DTCG 2025.10.
3. Define one icon set DNA (`icons.yaml`) and a motion intent table (state → timing/easing, reduced-motion fallback), honoring the chosen aesthetic direction.
4. Inventory components at the atomic level with keyboard and screen-reader acceptance criteria built in (R7, R8, R21).
5. Emit **DESIGN.md**: token layers + contrast proof, icon DNA, motion intent table, component inventory with a11y acceptance criteria.

**Entry gate:** Decision Manifest fully locked; DESIGN.md draft may not invent values absent from the manifest.

**Exit gate:** DESIGN.md is lint-clean — valid token format, zero failing contrast checks, every interactive state has a motion entry plus reduced-motion fallback, and every component has a11y criteria.

**Failure mode:** The `design-md` token-spec tool is absent (named gap). Hand-lint DESIGN.md against DTCG 2025.10 + WCAG contrast; never claim tool-generated output. If a contrast check fails, DESIGN cannot exit — revise the token, do not waive it.

**Handoff → BUILD:** the lint-clean **DESIGN.md contract**.

---

## 4 — BUILD

**Purpose:** Turn the contract into a rendered surface by emitting build *decisions* that an executor implements — component sourcing, native-CSS-vs-headless choices, and performance constraints — without emitting template code.

**Input from prior phase:** The lint-clean DESIGN.md contract (tokens, icons, motion intent, component inventory).

**Connector (used once):** `shadcn-ui/ui@shadcn` — canonical capability **Component sourcing & customization**: source registry components via CLI and customize them into the project's token system. (CLI 4.23.1 is a build-tool pin, not a component-library version — D5.)

**Exact actions:**
1. Decide component sourcing: pull primitives via shadcn CLI + registry, customize into DESIGN.md tokens; default Radix 1.3.1, opt into Base UI only per D1.
2. Decide native CSS vs library per D3: native CSS for layout/state (container queries, `:has()`, View Transitions) with a fallback for Newly-available features; headless primitives only for behavior CSS cannot express (focus management, keyboard, ARIA). No Newly-available feature as the sole mechanism for a critical interaction.
3. Bind the performance budget (quality-bar INP/LCP/CLS gates) with veto power over features; semantic HTML first, progressive enhancement, working no-JS fallback (R7).
4. Emit the **Build Decision Set** and have the executor render the preview surface. The skill emits decisions and `file:line` directives only — it writes no starter code, CSS, or component bodies (global rule).
5. Stand up a local preview (gap: no artifact-serving skill — use local file + browser tool only).

**Entry gate:** DESIGN.md lint-clean; no build decision may contradict a locked manifest choice.

**Exit gate:** Build Decision Set complete and traceable to DESIGN.md tokens; preview surface reachable in a browser; zero template/boilerplate code emitted by the skill.

**Failure mode:** Boilerplate drift — emitting scaffold code instead of decisions. Reject and re-emit as a rule/decision. Secondary: adopting a Newly-available CSS feature as the only path for a critical interaction → require fallback before exit.

**Handoff → GATE:** the **Build Decision Set + rendered preview surface**.

---

## 5 — GATE

**Purpose:** Prove the rendered surface against the god-tier quality bar with observed evidence, and return a scored verdict with a binding constraint — before anything ships.

**Input from prior phase:** The Build Decision Set + reachable preview surface.

**Connector (used once):** `omh-visual-qa` — canonical capability **Rendered visual QA gate**: run observed-only QA across viewport/state captures and return a score with PASS / REVISE / BLOCK.

**Exact actions:**
1. Capture the surface across viewports and states (desktop/mobile, default/hover/focus/error/empty/reduced-motion).
2. Execute all six measurable quality gates defined below and attach evidence (rule IDs, screenshots, timings) to a single report.
3. Name the binding constraint and record every accepted tradeoff.
4. Emit the **Gate Report**: per-gate scores, overall verdict (PASS / REVISE / BLOCK), binding constraint, evidence, and tradeoffs.

**Entry gate:** Preview surface reachable and Build Decision Set complete; a gate may not run on an unrendered surface.

**Exit gate:** All six quality gates measured with evidence; verdict is PASS (no BLOCK, no unresolved REVISE item); binding constraint named and tradeoffs recorded.

**Failure mode:** Tooling gap — browser-vision/CDP/console capture may be absent; a "PASS" with no evidence is invalid. Mark unverifiable gates `UNVERIFIED` and withhold the PASS verdict rather than assert unverified success.

**Handoff → SHIP:** the evidence-backed **Gate Report** (PASS only).

---

## 6 — SHIP

**Purpose:** Package the approved surface, its evidence, and its handoff for delivery and sign-off, so the work is reproducible and auditable after the session.

**Input from prior phase:** The Gate Report with a PASS verdict and attached evidence.

**Connector (used once):** `omh-deliverable-package` — canonical capability **Design handoff & ops governance**: emit executor-neutral handoffs with verification gates and deliverable/evidence tracking.

**Exact actions:**
1. Assemble the ship package: Decision Manifest, DESIGN.md, Build Decision Set, Gate Report, and source-of-truth links.
2. Attach the verification gates to each deliverable and record evidence status (delivered / pending / blocked) per tracked item.
3. Publish the preview/shareable artifact by the available path (local file + browser; no artifact-serving skill), and note the limitation.
4. Emit the **Ship Package**: deliverables, evidence ledger, preview link, sign-off checklist, and any carry-forward gaps (e.g., unconnected Figma MCP, absent design-md tool).

**Entry gate:** Gate Report verdict = PASS with evidence; a blocked or unverified gate cannot ship.

**Exit gate:** Every deliverable has a tracked evidence status; preview link valid; sign-off complete; all carry-forward gaps listed explicitly.

**Failure mode:** Shipping on unverified evidence or silently dropping a gap. If any deliverable is `blocked`, hold the ship and report it; never claim a gap was closed without a tool/evidence change.

**Handoff → end:** the **Ship Package** (terminal artifact; no seventh phase).

---

## God-tier quality bar (measurable gates, executed in GATE)

Each gate has one canonical capability, named once here, distinct from the six phase connectors. These are the "six measures" the Gate Report must score with evidence.

| # | Dimension | Canonical capability (used once) | Measurable gate |
|---|---|---|---|
| Q1 | Accessibility | `omh-accessibility-audit` — **Accessibility audit (WCAG 2.2 AA)** | 0 critical / 0 serious violations with stable rule IDs + evidence; keyboard-only pass; focus indicator ≥3:1 contrast and ≥2 CSS px perimeter; target size ≥24×24 px (2.5.8); reflow clean at 320 px; no colour-only signalling; semantic landmarks + H1→H2→H3 order + no-JS fallback present. |
| Q2 | Performance | `vercel-labs/agent-skills@vercel-react-best-practices` — **React / Next performance rules** | INP (not FID) p75 ≤ 200 ms; LCP ≤ 2.5 s; CLS ≤ 0.1; 0 long tasks > 50 ms on the critical path; budget has veto power over at least one proposed feature. |
| Q3 | Visual polish | `pbakaus/impeccable@polish` — **Final polish pass** | 0 unresolved polish findings; 100% of visual values trace to DESIGN.md tokens (0 magic numbers); type scale, spacing rhythm, and edge alignment all conform; no generic placeholder imagery. |
| Q4 | No-generic-slop | `pbakaus/impeccable@impeccable` — **Anti-slop taste bar / slop detection** | 0 slop tells from the detector; every surface traces to the recorded aesthetic direction; no default/AI-generic styling; explicit anti-generic stance present at DESIGN and GATE. |
| Q5 | Motion craft | `emilkowalski/skill@emil-design-eng` — **Motion craft / design-engineering detail** | 100% of interactive states have a recorded timing/easing in DESIGN.md; `prefers-reduced-motion` fallback verified; 0 unmotivated motion; micro-interactions ≤ 300 ms or documented exception. |
| Q6 | Award-bar score | `omh-award-bar-score` — **Award-bar scoring** | Composite ≥ 8.0/10 on published CSSDA/Awwwards axes with no axis < 6.0; binding constraint named; all tradeoffs recorded; score is a decision artifact, not a vendor claim. |

**Award-bar gate rule:** a surface passes GATE only if all six gates are PASS/measured; the overall award-bar score is reported alongside the binding constraint, never as a vanity number.

## No-boilerplate rule (global)

Emit **rules and decisions**, never **template code**. The super-skill's output is canonical imperatives, gate definitions, connector assignments, and named handoff artifacts. It never emits starter scaffolds, CSS/JS/HTML boilerplate, or copy-paste component bodies. A build need is expressed as a decision (which primitive, which native-CSS feature, which token, which gate) for an executor to implement; code surfaces only as `file:line` findings or rule text. This applies to every phase and every quality gate.

## Connector registry (each capability appears exactly once)

| Phase / gate | Canonical capability | Connector |
|---|---|---|
| 1 DISCOVER | Design brief & orchestration | `omh-design-orchestration` |
| 2 DECIDE | Aesthetic direction | `anthropics/skills@frontend-design` |
| 3 DESIGN | Design-system authoring (DESIGN.md contract) | `omh-frontend` |
| 4 BUILD | Component sourcing & customization | `shadcn-ui/ui@shadcn` |
| 5 GATE | Rendered visual QA gate | `omh-visual-qa` |
| 6 SHIP | Design handoff & ops governance | `omh-deliverable-package` |
| Q1 | Accessibility audit (WCAG 2.2 AA) | `omh-accessibility-audit` |
| Q2 | React / Next performance rules | `vercel-labs/agent-skills@vercel-react-best-practices` |
| Q3 | Final polish pass | `pbakaus/impeccable@polish` |
| Q4 | Anti-slop taste bar / slop detection | `pbakaus/impeccable@impeccable` |
| Q5 | Motion craft / design-engineering detail | `emilkowalski/skill@emil-design-eng` |
| Q6 | Award-bar scoring | `omh-award-bar-score` |

All 12 connectors and 12 capability names are distinct — no capability repeated.

## Handoff chain (no broken links)

DISCOVER → **Design Brief** → DECIDE → **Decision Manifest** → DESIGN → **DESIGN.md contract** → BUILD → **Build Decision Set + preview surface** → GATE → **Gate Report (PASS)** → SHIP → **Ship Package** (terminal). Each artifact is the next phase's entry gate; a failure mode blocks the handoff rather than passing a degraded artifact forward.
