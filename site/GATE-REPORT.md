# Gate report — god-tier-website showcase site

Date: 2026-11-28. Scope: the static site in `site/`, built with the v4.0 skill itself. Evidence files are in `site/evidence/`. Lab numbers are not field p75 data.

## Measured deltas from repair round 1

| Change | Before | After | Viewport / source |
|---|---:|---:|---|
| H1 max font size | 80px | 64px | `site/assets/css/site.css`, visual capture |
| Gate cell height | 56px | 72px | `site/assets/css/site.css` |
| Gate-ledger context | none | caption + accent rule | `site/index.html` |
| Small targets (<24px) | 10 | 0 | live DOM measurement at 390px |
| First action Y | 514px | 262px | live DOM measurement at 390px |
| Page horizontal overflow | none | none | 390px and 768px captures |
| Search clear result | 0 shown | 5 shown | live interaction after cache disable |
| Copy failure path | manual instruction | command selected (71 chars) | live interaction |

## Gate status

| Gate | Status | Evidence |
|---|---|---|
| Q1 A11y | PASS | axe-core 4.14.1 on all four pages: 0 violations; 24/22/25/22 passes. One `color-contrast` incomplete per page on the `aria-hidden` wordmark glyph, not critical or serious. 390px: 0 small targets, no overflow. |
| Q2 Perf | UNVERIFIED | Lab only: DCL 43ms, 2 resources, 18,779 B transfer, 0 long tasks observed. No field p75 INP/LCP/CLS; LCP and CLS observers did not emit a value. One budget veto recorded in DESIGN.md: no GPU hero canvas. |
| Q3 Visual | UNVERIFIED | Last completed visual verdict: 88/100, zero Blocker or High defects, gate ledger reads as an intentional signature and headline scale is balanced. Below the ≥90 bar, so no PASS. A final gate-typography refinement was applied and recaptured; a fresh scored verdict was not obtained before publication. |
| Q4 No slop | PASS | `DESIGN.md` names Linear, Stripe Docs, Vercel Docs and an ordinary-output baseline; model default overridden with hex palette, font stack and radius knob. Refused patterns are written as reviewable rules. |
| Q5 Motion | PASS | One signature reveal (opacity + translateY, 220ms `cubic-bezier(.2,.7,.2,1)`); micro 140ms; theme 160ms; reduced-motion branch rendered with opacity `1` and transform `none`. |
| Q6 Award | UNVERIFIED | Per-axis self-assessment not yet scored against the captured frames. |
| Q7 GPU | N/A | No GPU, WebGL, shader or canvas feature ships. The capability/fallback contract does not apply; no blank canvas risk exists. |
| Q8 Motion | PASS | Animation audit: only opacity/transform reveal; no scroll-linked interpolation, no rAF loop, no autoplay, text opacity ends at 1, no view transitions. 0 long tasks observed in lab. |
| Q9 Content | PASS | `PROVENANCE.md` has 21 sourced rows and zero fictional rows. No third-party logo, testimonial, customer count or outcome boast appears. |
| Q10 Taste | UNVERIFIED | `TASTE-DELTA.md` documents hierarchy, type, spacing and signature against the named baseline. Structural delta is visible; final scored PASS still requires a fresh ≥90 visual verdict. |

## Captures

- `evidence/home-1440.png` — light desktop after repair round 1.
- `evidence/home-768.png` — tablet after repair round 1.
- `evidence/home-390.png` — phone after density repair; first action at 262px.
- `evidence/home-1440-dark.png` — dark desktop after repair round 1.
- `evidence/axe-results.json` — axe-core results for all four pages.

## Interaction checks

- Theme toggle: `light → dark`, label `Dark → Light`, `aria-pressed` updated.
- Copy: clipboard API blocked in the automation browser; fallback selects the 71-character command and announces the keyboard alternative.
- Search: irrelevant query shows 0 items and the empty state; clear restores 5 items.
- Reduced motion: emulated `prefers-reduced-motion: reduce` renders reveal elements at opacity 1, transform none.

## Limitations

- Axe incomplete entries are confined to a decorative `aria-hidden` glyph; they are not PASS blockers under Q1's critical/serious threshold.
- Dark and tablet captures are post-repair but were not separately critiqued at the same depth as the 1440px light view.
- Field Core Web Vitals cannot exist for a site with no real-user traffic yet; Q2 remains UNVERIFIED by design.
