# Gates and evidence

The skill has ten binding gates. A claim of PASS needs the artifact named here. `UNVERIFIED` is terminal: no later phase, comparison wrap-up or verifier may relabel it PASS.

| Gate | What PASS requires | Artifact |
|---|---|---|
| Q1 | 0 critical/serious axe violations, keyboard path, focus >=3:1, targets >=24px, 320px reflow, no-JS fallback | axe output + keyboard/reflow notes |
| Q2 | INP p75 <=200ms, LCP <=2.5s, CLS <=0.1, 0 long tasks >50ms, at least one feature vetoed by budget | perf trace + veto list |
| Q3 | Visual verdict >=90/100, zero FAIL axes, top FAILs with smallest fixes, <=3 repair rounds | critique + before/after captures |
| Q4 | Named model default and ordinary baseline, zero inherited tells without rationale, direction tokens in `DESIGN.md` | anchor + `DESIGN.md` |
| Q5 | Every interactive state has timing/easing, reduced-motion rendered, zero unmotivated motion, micro <=300ms | state matrix + reduced-motion frame |
| Q6 | CSSDA 40/30/30 >=8.0 or Awwwards 40/30/20/10 >=6.5, per-axis evidence, reference anchor, binding constraint | award scorecard |
| Q7 | Capability checks, fallback at every viewport, zero blank canvases, pinned renderer, payload delta | capability matrix + fallback captures |
| Q8 | Animation audit clear, compositor-only, text opacity >=1, pause control, view transitions conform, no long task | audit + motion frames |
| Q9 | Provenance ledger complete, zero unsourced stats/quotes/logos, dual-mode parity, named refuse-list absence | `string | status | source` ledger |
| Q10 | Beats named baseline on hierarchy, type, spacing and signature with rendered evidence; one named signature | taste-delta table + captures |

## The visual loop

`anchor → render → critique → repair` runs before Q3, Q6 and Q10 can PASS. The critique names each FAIL and the smallest change that flips it. Repair is capped at three rounds; if the score is still below the bar, the gate stays UNVERIFIED.

## Award scoring is self-assessment only

Q6 records a scorecard against published weights. It is not a claim that CSSDA or Awwwards judged the site. Keep the evidence per axis; do not round the score up or drop a FAIL axis.
