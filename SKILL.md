---
name: god-tier-website
description: "Use when building award-tier websites. One six-phase flow."
license: MIT
metadata:
  tags: [website, ui, ux, frontend, design-system, accessibility, wcag, award-tier, taste, motion]
  retrieval_date: "2026-11-28"
  evidence_key: E=observed I=inference G=gap
  version: "4.0"
---

# God-tier website — taste-first compact core

Revision 6 (2026-11-28): frontend taste rewrite for UI/UX and motion, with a blocking visual loop, reference anchors, provenance and a compact TOON injection. The full 117-rule C1–C117 catalog is preserved in `references/capabilities.toon` with a JSON twin at `references/capabilities.json`; the pre-rewrite text is archived at `references/SKILL.v3.2.full.md`.

This file is the default LLM injection surface. Do not inject the full appendix unless a deep rule lookup is needed.

```toon
anchor[3]{k,v}:
  refs,"2-3 named pages to beat or differ from"
  baseline,one ordinary-output page
  rule,no direction from inferred vibe globals alone
conflict[3]{k,v}:
  rank,user-visible impact
  record,tradeoff plus evidence that settled it
  rerun,visual gate after applying higher-impact rule
desc: Use when building award-tier websites. One six-phase flow.
files[6]: references/capabilities.toon,references/capabilities.json,references/visual-gate.md,references/provenance.md,references/conflict.md,references/reference-anchor.md
gates[10]{id,text}:
  Q1,"A11y: 0 critical/serious axe violations, keyboard, focus >=3:1, targets >=24px, reflow 320px, no-JS fallback."
  Q2,"Perf: INP p75 <=200ms, LCP <=2.5s, CLS <=0.1, 0 long tasks >50ms, budget vetoes >=1 feature."
  Q3,"Visual: verdict >=90/100, zero FAIL axes, top FAILs named with smallest fixes, repair/recapture <=3 rounds; UNVERIFIED blocks."
  Q4,"No slop: named model default and ordinary baseline, zero inherited tells without rationale, direction tokens in DESIGN.md."
  Q5,"Motion craft: 100% interactive states have timing/easing, reduced-motion rendered, zero unmotivated motion, micro <=300ms."
  Q6,"Award: CSSDA 40/30/30 >=8.0 or Awwwards 40/30/20/10 >=6.5, per-axis evidence, reference anchor, binding constraint; self-assessment only."
  Q7,"GPU/shader: capability checks, fallback at every viewport, zero blank canvases, pinned renderer, payload delta."
  Q8,"Motion fidelity: animation audit clear, compositor-only, text opacity >=1, pause control, view transitions conform, no long task."
  Q9,"Content: provenance ledger complete, zero unsourced stats/quotes/logos, dual-mode parity and named refuse-list absence."
  Q10,"Taste delta: beats named reference baseline on hierarchy, type, spacing and signature with rendered evidence; one named signature; UNVERIFIED blocks."
law[5]: "Emit rules, decisions and named artifacts; no template code. Code appears only as file:line findings.","One capability per phase, one artifact per phase; a failure mode blocks the handoff.","No evidence, no PASS. UNVERIFIED cannot be relabelled PASS by a later phase, comparison wrap-up or verifier.",Visual claims require fresh rendered evidence; programmatic checks never substitute for visual QA.,"Deliver measured deltas, then verified sections, then limitations; no openers, closers, restatements or tool narration."
loop[4]{n,do}:
  1,"Anchor: name 2-3 reference pages plus one ordinary-output baseline; record variance decisions."
  2,"Render: capture 1440/768/390 and required states after the last edit."
  3,"Critique: score against rubric and award axes; name each FAIL with the smallest change that flips it."
  4,"Repair: fix, recapture, rescore; Q3/Q6/Q10 PASS only after a clean score."
motion[12]{id,text}:
  M1,Motion communicates state or causality; decorative loops with no job are removed.
  M2,"Every interactive state has timing/easing tokens in DESIGN.md; spring period and easing named, not guessed."
  M3,prefers-reduced-motion branch is built and observed on the rendered frame for every animated state.
  M4,Scrub and scroll-linked motion animate transform/opacity only; layout-property animation and scroll-listener position writes fail.
  M5,"One hero effect per view; marquee, ticker, parallax and scroll hijack compete and lose unless one is the declared signature."
  M6,Micro-interactions <=300ms; page transitions <=500ms; anything longer exposes visible pause/hide reachable by keyboard and touch.
  M7,"Native view transitions use one reused view-transition-class; cross-document transitions need an opt-in second page, never a claim."
  M8,"Scroll-driven motion is native first; library use requires anchors, nested-scroll handling, teardown and INP budget."
  M9,"Text opacity never drops below 1 in a reveal; contrast is checked on the rendered frame, not only on tokens."
  M10,"Animation audit is recorded and clear before Q8 PASS: no layout scrubs, orphan tweens, missing reduced-motion branch or unpinned plugin."
  M11,A motion signature is one deliberate transition tied to content logic; repeated morphs and random staggers are rejected.
  M12,Zero long tasks >50ms on the critical path; no heavy rAF loop when CSS or WAAPI can express the same behavior.
name: god-tier-website
phases[6]{id,connector,out,gate}:
  DISC,C4,Design Brief + anchor + provenance seed,authorized scope + 2-3 reference pages + baseline
  DEC,C1,Decision Manifest,"direction tokens, model default named, variance recorded"
  DES,C5,DESIGN.md,"tokens, type/spacing/hue scales, state matrix, motion intent"
  BLD,C24,Build Decision Set + preview,rendered at 1440/768/390 and states
  GATE,C30,Gate Report Q1-Q10,"visual verdict >=90, provenance ledger, zero BLOCK"
  SHIP,C38,Ship Package,all gates PASS with fresh evidence
prov[3]{k,v}:
  row,string|status|source
  status,brief-sourced or fictional
  block,unsourced row stops SHIP
ui[12]{id,text}:
  U1,One hierarchy leads; adjacent elements never compete at equal weight.
  U2,Modular type scale; display and body have distinct roles; no default face; fluid clamp; CJK body >=14px.
  U3,Spacing comes from a scale; sections breathe by weight; edge clear-space and grouped footer; no orphan links.
  U4,"Layered color with written hue-family list, deliberate accent budget, semantic states and rendered contrast >=4.5:1 body / 3:1 large."
  U5,"One signature element a template would not have; marquee, glass, gradient and blurry shadow each carry a stated reason."
  U6,"Name the model's house aesthetic before using it; override only with hex palette, typeface stack and geometry tokens, never negations."
  U7,"Pick one primary direction: operational, minimalist/editorial, premium/soft or bold/expressive; domain fit outranks ornament."
  U8,Content before chrome; use real product-surface evidence instead of abstract placeholder charts or filler copy.
  U9,"Every statistic, quote, logo and figure has a provenance row: brief-sourced or fictional; unsourced means removed or BLOCKED."
  U10,"Rendered state coverage for default, hover, focus-visible, active, disabled, loading, error and empty; primary and secondary actions both visible."
  U11,"1440/768/390 with safe-area insets, >=24px targets, no dense walls, and contact reachable without full scroll."
  U12,"Interface copy uses reader words, one verb per action, error cause plus exit, empty state plus control; reject 01/02/03 without real order."
v: "4.0"
```

## Always-on use

1. Follow `loop`: anchor → render → critique → repair. Q3/Q6/Q10 cannot PASS without its visual artifact.
2. `UNVERIFIED` is terminal for that gate; no later phase, comparison wrap-up or verifier may relabel it PASS.
3. Load `references/visual-gate.md`, `references/provenance.md`, `references/conflict.md` and `references/reference-anchor.md` when those gates execute.
4. Full capability rules C1–C117 live in `references/capabilities.toon`; use `references/capabilities.json` for tooling. Deep details on prior merges remain in the archived v3.2 file.
