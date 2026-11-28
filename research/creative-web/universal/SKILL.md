---
name: universal-super-skill-forge
description: Use when merging domain skills into one super skill.
license: MIT
metadata:
  tags: [skills, synthesis, dedup, six-phase, evidence, ab-compare, meta-skill, domain-agnostic]
  retrieval_date: "2026-11-27"
  evidence_key: "E=observed I=inference G=gap C=contested"
---

# Universal super-skill forge

Turn any domain's scattered skills into one loadable six-phase super skill, then prove it works. Use this for creative web, data pipelines, release engineering, legal review, or any field with a body of specialist skills. The output is one authoritative artifact with a deduplicated rule set, dated pins, measurable gates, and an A/B comparison against a baseline built from identical inputs. This skill emits rules, decisions, gates, and named artifacts — never template code.

Read retrieval date and evidence key from frontmatter. Every pin, rule, and claim is [E] unless marked otherwise. Install commands are documented-only: record them, never execute them.

## Operating law

1. Emit imperatives, gate definitions, connector assignments, and named artifacts; code appears only as `file:line` findings. Applies to every phase and gate in every domain.
2. One capability per phase, one artifact per phase. A failure mode blocks the handoff rather than degrading it.
3. Dedup invariant: each canonical rule ID and rule text appears exactly once, in its home section. Everywhere else reference it by ID only. No capability is used twice.
4. Source skill ids appear only in the registry. Body text names capabilities by ID, never by vendor or install id.
5. Mark every unverified claim [G] and every disputed claim [C]; exclude both from binding decisions. Never assert a contested claim as settled.
6. Require an authorized problem statement and a named domain; stop and ask if either is absent. Never invent scope.
7. Measure before asserting: any PASS without attached evidence is invalid. Withhold PASS on unverifiable gates.
8. Pin before building: every external tool, spec, and standard carries one dated exact version with a source URL. No draft, alpha, or unattributed percentage enters a binding pin.
9. For with/without comparisons, freeze all non-target variables; a difference caused by different content, stack, or evaluator is invalid evidence.
10. Stop at the terminal artifact. There is no seventh phase.

## Evidence marks

- [E] Observed directly on the retrieval date with a source.
- [I] Inference from observed facts — label the reasoning, do not present as observed.
- [G] Absent, unverified, or tool-unavailable. Route to the nearest validation path or mark BLOCKED.
- [C] Contested or self-reported. Direction of travel only; never a binding decision, gate, or pin.

Carry forward gaps [G] explicitly into the Ship Package. Never silently close a gap.

## Flow at a glance

| Phase | Connector | Artifact out | Entry gate |
|---|---|---|---|
| 1 DISCOVER | research lanes | Domain Brief | Authorized problem statement + named domain |
| 2 DECIDE | dedupe engine | Merge Manifest | Brief accepted |
| 3 DESIGN | contract author | Super-skill SPEC | Manifest locked |
| 4 BUILD | renderer | Skill artifact + two variants | SPEC lint-clean |
| 5 GATE | measured gates + A/B | Gate Report (PASS) | Both variants render |
| 6 SHIP | packager | Ship Package (terminal) | PASS + evidence |

## 1 — DISCOVER

- Purpose: scope the domain, identify the target user and success context, and map the specialist lanes whose skills will be researched; settle what and for whom before any merge or structure choice.
- Input: none (root). Trigger = authorized problem statement + named domain; otherwise stop and ask.
- Connector: research lanes (broadest credible coverage of the domain).
- Actions:
  1. Restate problem, audience, domain boundary, and success context; tag observed [E] and unverified [G].
  2. Enumerate specialist lanes (craft, build, QA, delivery, and any domain-specific lane); name lane ownership.
  3. Research SOTA skills per lane: search catalogs, registries, specs, and release notes; capture source URL and retrieval date per claim.
  4. Record install counts as self-reported [C], directional only; never as ground truth.
  5. Emit the Domain Brief: problem, users, boundary, lane map, candidate skill inventory with sources. No structure or tool decisions.
- Entry gate: authorized scope present and domain named; no action on an unconfirmed scope.
- Exit gate: named user set, explicit boundary, lane-ownership map, sourced candidate inventory; zero scope-changing [G].
- Failure mode: research craft gap [G] or no catalog access. Route to the nearest validation path; if inventory cannot be grounded, mark BLOCKED and stop rather than fabricating skills.
- Handoff → DECIDE: the accepted Domain Brief.

## 2 — DECIDE

- Purpose: dedupe the candidate inventory against a canonical base, assign stable IDs, lock the merge plan and contested exclusions, so DESIGN has no open choices.
- Input: accepted Domain Brief (users, boundary, lanes, inventory).
- Connector: dedupe engine.
- Actions:
  1. Establish the canonical base (existing rules, gates, registry, pins) that new material must merge into; if none exists, seed it from the strongest source.
  2. Compare every candidate claim against the base. Drop any claim already covered; retain a partial overlap once only with a distinct narrow scope and a new ID.
  3. Assign one fresh ID per net-new capability; write one imperative line per ID with exactly one phase. Never duplicate a rule text or an ID.
  4. Add registry rows only for ids absent from the base; one row per source skill id, with source URL and documented install command.
  5. Pin every new tool/spec/standard to a dated exact version with a source URL; reject draft/alpha as stable and check peer ranges.
  6. Mark contested inputs [C] and excluded gaps [G]; list each explicitly as NOT binding.
  7. Emit the Merge Manifest: rule ID map, registry delta, pin table, gate additions, overlap decisions, contested exclusions.
- Entry gate: brief accepted; no decision may contradict it.
- Exit gate: one authoritative line per capability; IDs unique; registry ids unique; zero [C]/[G] items treated as settled; pins dated and sourced; deltas counted.
- Failure mode: premature consensus on a vendor trend or draft spec. Mark unsupported choices OPEN and exclude them rather than guessing.
- Handoff → DESIGN: the locked Merge Manifest.

## 3 — DESIGN

- Purpose: author the single SPEC that the loadable skill and both build variants must obey — operating law, six phases with entry/exit gates, dedup invariant, evidence marks, pin discipline, gate bars, and registry.
- Input: locked Merge Manifest (rules, registry, pins, gates, exclusions).
- Connector: contract author.
- Actions:
  1. Write the operating law as imperatives covering dedup, evidence, pins, parity, and no-boilerplate output.
  2. Define all six phases with purpose, input, actions, entry gate, exit gate, failure mode, and handoff; each phase owns exactly one artifact.
  3. State the dedup invariant verbatim and define the ID reference convention; every other section references capabilities by ID only.
  4. Write measurable gate bars: numeric thresholds, required evidence per gate, and the rule that UNVERIFIED blocks PASS. Prevent metric overlap between gates.
  5. Write the A/B protocol with frozen controlled variables, one independent variable, and defined dependent metrics.
  6. Emit the SPEC: frontmatter contract, operating law, phases, dedup invariant, pin table, gates, A/B protocol, registry, worked example, gaps.
- Entry gate: manifest fully locked; no invented value absent from it.
- Exit gate: lint-clean — every rule appears once, every phase has entry and exit gates, every gate has a bar, every pin is dated, no contested claim is binding, no boilerplate template emitted.
- Failure mode: contract drift or duplicate rule text. Re-emit the affected section as rules/decisions; never patch a second copy. A failing lint cannot be waived.
- Handoff → BUILD: the lint-clean SPEC.

## 4 — BUILD

- Purpose: render the SPEC into a loadable artifact and stand up both comparison variants — with the super skill and without it — from identical frozen inputs.
- Input: lint-clean SPEC.
- Connector: renderer.
- Actions:
  1. Emit the loadable skill: YAML frontmatter (name, description under 60 chars starting `Use when`, license, metadata tags) and an imperative body with all required sections.
  2. Freeze the comparison inputs: same content, persona/audience, stack/toolchain, target environment, task, time budget, and evaluator for both variants.
  3. Build the with-skill variant using the SPEC; build the baseline from the same frozen inputs without the skill and without the specialism.
  4. Render both variants and capture baseline evidence before any edit or comparison.
  5. Validate the skill is loadable (frontmatter parses; tags and description conform) and that both variants are reachable in the target environment.
- Entry gate: SPEC lint-clean; no variant may contradict it or the frozen inputs.
- Exit gate: skill loads; both variants render from identical inputs; zero boilerplate emitted; baseline evidence captured.
- Failure mode: input drift between variants (boilerplate drift, different content, different stack). Reject that comparison and rebuild from the frozen set.
- Handoff → GATE: loadable skill + rendered with-skill and baseline variants.

## 5 — GATE

- Purpose: prove the artifact against measurable gates with observed evidence, run the controlled A/B comparison, and return a scored verdict plus a binding constraint before anything ships.
- Input: loadable skill + both rendered variants.
- Connector: measured gates + A/B.
- Actions:
  1. Capture both variants across the same viewports/states or domain-equivalent conditions before any edit.
  2. Run every gate; attach rule IDs, screenshots, timings, or logs to one report. Mark unverifiable gates UNVERIFIED and withhold PASS.
  3. Run the same automated audit on both variants; report pass counts, defect counts, and the measured delta.
  4. Compute the with/without metrics from identical inputs; attribute every difference only to the skill's presence.
  5. Name the binding constraint and record each accepted tradeoff and each unmeasured dimension.
  6. Emit the Gate Report: per-gate scores, A/B measured table, PASS / REVISE / BLOCK, constraint, evidence, tradeoffs, limitations.
- Entry gate: both variants rendered and inputs confirmed identical; never gate an unrendered surface.
- Exit gate: all gates measured with evidence; verdict PASS (no BLOCK, no unresolved REVISE); constraint named; deltas measured; limitations listed.
- Failure mode: evidence capture unavailable [G] or a confounded comparison. A PASS with no evidence or differing inputs is invalid.
- Handoff → SHIP: the evidence-backed Gate Report (PASS only).

## 6 — SHIP

- Purpose: package the approved skill, its evidence, its A/B comparison, and its gaps for reproducible, auditable delivery.
- Input: Gate Report with PASS and attached evidence.
- Connector: packager.
- Actions:
  1. Assemble the Domain Brief, Merge Manifest, SPEC, loadable skill, Gate Report, and source-of-truth links.
  2. Attach evidence status to each deliverable: delivered / pending / blocked.
  3. Publish by the available path and note any serving or environment limitation [G].
  4. Emit the Ship Package: deliverables, evidence ledger, A/B write-up, sign-off checklist, and carry-forward gaps.
- Entry gate: verdict PASS with evidence; a blocked or unverified gate cannot ship.
- Exit gate: every deliverable has tracked evidence; publish path valid; sign-off complete; all gaps listed.
- Failure mode: shipping on unverified evidence or silently dropping a gap. Hold the ship on any blocked deliverable; never claim a gap closed without a tool or evidence change.
- Handoff → end: the Ship Package (terminal artifact; no seventh phase).

## Dedup invariant

One authoritative copy of each capability. State it once in the home section; reference it everywhere else by ID only.

- Rule text and ID appear exactly once each; a second copy is a lint failure, not a cross-reference.
- Source skill ids live only in the registry; body text never repeats an install id.
- A candidate already covered by the base is dropped, not restated. A partial overlap is retained once with a distinct narrow scope and a new ID.
- Registry ids are unique; no source skill maps to two rows.
- Gate metrics do not overlap: each gate measures one dimension with a distinct bar.
- Contested [C] and absent [G] claims are listed and excluded from rules, registry, pins, and verdicts.

## Version-pin discipline

One authoritative pin table; reference pins by name elsewhere.

- Pin exact versions with a retrieval date and source URL for every tool, library, spec, and standard the domain uses.
- Treat draft, candidate, alpha, and unattributed percentage claims as non-binding; never pin them as stable.
- Verify declared peer ranges before adopting a new major; record the check.
- Mark pins point-in-time. Re-pull before republishing; record what changed.
- One pin, one row. Do not restate a pin's version in prose outside the table; cite the pin name.
- Self-reported counts and benchmark multipliers are directional [C], never hard budgets.

## Quality bar

Run only in GATE. Pass only if every gate is measured PASS with evidence; UNVERIFIED blocks PASS. Report the composite beside the binding constraint, never as a vanity number.

| Gate | Dimension | Required evidence | Default bar |
|---|---|---|---|
| G1 | Scope & coverage | Brief + inventory sources | All lanes covered; zero scope-changing [G] |
| G2 | Dedup integrity | Rule/registry ID audit | Zero duplicate IDs or rule texts; all overlaps decided |
| G3 | Contract lint | SPEC check | Every phase has entry + exit gates; one line per rule |
| G4 | Artifact loadability | Parse/load result | Frontmatter valid; description < 60 chars from `Use when` |
| G5 | A/B validity | Frozen-input record + audit | Identical controlled variables; one independent variable |
| G6 | Evidence completeness | Per-gate ledger | No PASS without evidence; all gaps carried forward |

Add domain gates as needed, with numeric bars and distinct metrics; name each once and prevent overlap with G1–G6.

## A/B comparison protocol (controlled variables)

Build with and without the super skill from the same inputs. A difference from different content, stack, or evaluator is invalid.

1. Freeze controlled variables: content, persona/audience, stack/toolchain, target environment, task, time budget, evaluator, and measurement method. Write them to a frozen-input record.
2. Set exactly one independent variable: presence or absence of the super skill. Change nothing else between variants.
3. Choose dependent metrics before building — for example time-to-artifact, gate pass rate, defect count, payload size, rubric score, or tool calls. Define how each is measured.
4. Build both variants from the frozen inputs; capture baseline evidence before any edit.
5. Render and audit both under identical conditions; run the same audit script on each; report pass counts and the measured delta.
6. Build the comparison view at one shared viewport/condition; if a container refuses an override, size the parent, not the child.
7. Record the write-up: measured deltas first, then sections verified, then limitations — explicitly what was NOT measured (field metrics, user interviews, human review).
8. Attribute each delta only to the independent variable. If inputs drifted, discard the comparison and rebuild.

## Worked website example

Applied in the SOTA creative-web run. Domain: award-tier creative websites. Canonical base: installed `god-tier-website/SKILL.md` (C1–C40, R1–R21, D1–D7, Q1–Q6, 44-row registry).

- DISCOVER: three research lanes — Three.js/WebGPU shaders, generative craft, motion/GSAP — each with source URL and retrieval date 2026-11-27; candidate inventory captured, install counts marked [C].
- DECIDE: deduped against the base. Net-new rules C41–C64 (24), 11 new registry rows, 35 dated pins, two new gates Q7 (GPU/shader integrity) and Q8 (motion fidelity). Dropped all claims already covered (e.g. reduced-motion gating, INP-over-FID, no-JS fallback); retained partial overlaps once with narrow scope; excluded every contested claim (WebGPU spec-state conflict, Safari default status, GSAP licensing, self-reported counts).
- DESIGN: authored the v2 SPEC with one imperative line per rule, the six phases with entry/exit gates, the dedup invariant and ID convention, the pin table, Q1–Q8 bars, and this A/B protocol.
- BUILD: rendered the with-skill variant and a baseline from identical content, persona, and stack; validated frontmatter and loadability; captured baseline PNGs.
- GATE: ran Q1–Q8 with evidence and the controlled A/B comparison; named the binding constraint; listed unmeasured dimensions (field CWV, screen-reader sessions, user interviews).
- SHIP: published the universal SKILL.md plus comparison and carry-forward gaps; no claim made on unverified counts or contested spec state.

## Gaps

- [G] No automated dedupe checker; the ID/text uniqueness audit is manual and must be evidenced.
- [G] Install counts and trend percentages are self-reported across aggregators; re-verify before any ship-time count claim.
- [G] Spec-state conflicts and license terms are contested; exclude from pins and verdicts until resolved.
- [G] Domain-specific capability gaps (no installable skill) must be named, not papered over; route to the nearest validation path.
- [G] Field metrics, human review, and user interviews are not measured here; list them as limitations in every A/B write-up.
- [G] Pins are point-in-time; re-pull and record deltas before any republication.

HANDOFF: end. Terminal artifact is the Ship Package; no seventh phase.
