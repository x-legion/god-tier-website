# Examples

Each prompt names the skill explicitly. Copy them as-is, or replace the product and reference names.

## 1. Marketing landing page

```text
Use god-tier-website to build a landing page for an observability startup called Lattice.
Anchor against Linear and Vercel; name one signature element we should own.
Deliver DESIGN.md, a rendered preview at 1440/768/390, and a Gate Report Q1-Q10.
No unsourced stats, logos or quotes. Show the taste-delta table against the baseline.
```

**Expected behavior:** the agent anchors before design, writes direction tokens in `DESIGN.md`, renders all three widths, and produces a Gate Report with Q3, Q6 and Q10 evidence. It does not invent customer logos or metrics.

## 2. Product dashboard

```text
Build a dense analytics dashboard with god-tier-website. Primary direction: operational.
Use real-looking product surfaces instead of decorative charts. Cover default, hover,
focus-visible, loading, error and empty states. Keep INP p75 <=200ms and list any
feature vetoed by the performance budget.
```

**Expected behavior:** hierarchy follows the operational direction, state coverage is visible, and Q2 names a concrete veto rather than claiming everything fit.

## 3. Editorial portfolio

```text
Use god-tier-website for a photographer's editorial portfolio. Pick one primary direction
from the skill's four options and justify it against the reference pages you name.
One hero effect only. No marquee, glass cards or gradient blobs unless you name why.
```

**Expected behavior:** the agent chooses a direction with a reason, declares one signature, and applies U5/M5 rather than stacking generic effects.

## 4. Motion-heavy hero with fallback

```text
Use god-tier-website to build a product hero with scroll-driven motion and a WebGPU
fallback. Show the reduced-motion branch on the rendered frame, keep text opacity at 1,
and record the animation audit before claiming Q8 PASS.
```

**Expected behavior:** capability checks exist, the fallback renders at every viewport, motion is compositor-only, and Q7/Q8 stay UNVERIFIED until the audit and rendered frames exist.

## 5. Review an existing page

```text
Audit this page with god-tier-website. Use the C1-C117 appendix only where a rule applies.
Report file:line findings, score Q1-Q10, name the top three FAIL axes with the smallest
change that flips each one, and stop at three repair rounds.
```

**Expected behavior:** findings cite concrete locations; the critique names smallest fixes; no PASS is claimed without fresh rendered evidence.

## Weak prompt, and why it fails

```text
Make me a cool modern website with animations.
```

This gives no anchor, no product surface, no state coverage and no evidence target. The skill can still run, but Q4, Q9 and Q10 will stay UNVERIFIED because there is no named baseline and no provenance ledger.

Rewrite it as:

```text
Use god-tier-website to build a bold/expressive landing page for an AI note-taking app.
Anchor against two named pages and one ordinary-output baseline. Produce DESIGN.md,
rendered 1440/768/390 frames, a provenance ledger, and a Gate Report Q1-Q10.
```
