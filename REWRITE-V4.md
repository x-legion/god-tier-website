# v4.0 rewrite — taste-first compact core

Rewritten 2026-11-28 from the diagnosed blind spots in `SKILL-BLINDSPOTS.md`. No new capabilities were invented beyond the taste/gate rules needed to enforce the bar; all 117 earlier C rules were preserved in the appendix.

## Measured deltas

| Item | v3.2 | v4.0 | Delta |
|---|---:|---:|---:|
| `SKILL.md` bytes | 111,155 | 7,903 | -103,252 (-92.9%) |
| Core injection skill bytes | 2,779 (v1 core) | 7,167 (v2) | richer, still <8 KB |
| Capability appendix TOON | — | 29,158 B | load on demand |
| Capability appendix JSON | — | 32,072 B | tooling twin |
| Gates | Q1–Q9 | Q1–Q10 | +1 taste-delta gate |
| UI taste rules | implicit | U1–U12 | explicit |
| Motion taste rules | implicit/scattered | M1–M12 | explicit |
| Always-run loop | stated | 4-step blocking artifact | enforced |

## What changed

- `SKILL.md` is now a compact TOON block plus four always-on instructions. The full rule catalog is in `references/capabilities.toon` / `.json`; the old full text is archived at `references/SKILL.v3.2.full.md`.
- Q3 requires a visual verdict ≥90/100, zero FAIL axes, named smallest fixes, repair/recapture ≤3 rounds. Q6 requires published award weights with per-axis rendered evidence. New Q10 requires a named reference baseline and a taste delta on hierarchy, type, spacing and signature.
- Q1–Q10 share one terminal rule: `UNVERIFIED` cannot be relabelled PASS by a later phase, comparison wrap-up or verifier.
- Q9 now runs against a visible-string provenance ledger (`string | status | source`).
- UI taste rules U1–U12 cover hierarchy, type, spacing, color, signature, model-default override, domain fit, content evidence, provenance, state coverage, mobile density and interface copy.
- Motion taste rules M1–M12 cover state-causality, timing tokens, reduced motion, compositor-only scrubs, one hero effect, duration bounds, view transitions, native-first scroll motion, text opacity contrast, animation audit, motion signature and long-task budget.
- New reference files: `visual-gate.md`, `provenance.md`, `conflict.md`, `reference-anchor.md`. Both `god-tier-website` and `god-tier-website-core` carry them.

## Verified

- Project and installed `god-tier-website` copies are byte-identical: 7,903 B, sha256 `f31dd816cf70b6a6…`.
- Project and installed `god-tier-website-core` copies are byte-identical: 7,167 B, sha256 `04440215e09937a8…`.
- `skill_view(name='god-tier-website')` loads v4.0; `skill_view(name='god-tier-website-core')` loads v2.0; both frontmatter blocks parse.
- The core TOON block was encoded with `caveman_toon_encode` (7,266 B JSON → 6,537 B TOON) and decoded with `caveman_toon_decode` to the expected object.
- The 117 C rules in `capabilities.json` exactly match the archived v3.2 texts: 117/117, zero duplicate IDs, zero duplicate texts.
- `cmp -s` passed for both copy pairs.

## Limitations

- The new v4 gates have not yet been exercised end-to-end on a fresh website build; no claim is made that the taste bar is met in practice until a build carries the visual verdict, award axes and taste-delta artifacts.
- `capabilities.toon` has a JSON twin that was verified, but the full TOON appendix was not round-tripped through the TOON decoder in this run.
- Compression is lossless for rule texts but changes the skill's shape: deep capability lookup now requires loading a reference file instead of scanning the injection surface.
