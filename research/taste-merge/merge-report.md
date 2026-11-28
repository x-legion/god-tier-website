# Merge report — god-tier-website v2 → v3 (taste / impeccable / MWG)

Compiled 2026-11-28. Source: `Work/god-tier-website/research/taste-merge/synthesis.md`. Merge base: the profile copy of v2, which is a strict superset of the Work copy (it additionally carries standing rule 6, multi-variant parity wording and the payload-check breakage log); starting from it preserves every v2 rule from both copies. Output: both SKILL.md copies byte-identical v3, 86,228 bytes, SHA-256 `4ab9f1895d159b91547a2f2bf3d2f51303315a850f0b75503cd04a98521c22b7`.

## Before / after counts

| Item | Before (v2) | After (v3) | Delta |
|---|---|---|---|
| Canonical capability rules C | 64 (C1–C64) | 95 (C1–C95) | +31 |
| Quality gates Q | 8 (Q1–Q8) | 9 (Q1–Q9) | +1 |
| Award rules R | 21 | 21 | 0 |
| Decisions D | 7 | 7 | 0 |
| Total canonical rules | 100 | 132 | +32 |
| Phase-map rows | 6 | 12 | +6 (v3 map) |
| Registry rows | 55 | 55 | 0 new; 3 extended |
| Version-pin rows | 49 | 54 | +5 dated |
| Gap-ledger rows | 0 | 24 | +24 |
| Dedup candidates accounted for | 0 | 77 | +77 (2 dropped overlaps named) |
| SKILL.md lines | 493 | 748 | +255 |
| SKILL.md bytes | 53,761 | 86,228 | +32,467 |
| Frontmatter version | 2.0 | 3.0 | +1 major |

## Diff summary

- Frontmatter: `version` 2.0 → 3.0; `name`, `license`, `description` (the `Use when` trigger), tags and evidence key unchanged. Ruby YAML load succeeds.
- Added v3 provenance paragraph; widened Operating law 3 dedup range to C1–C95 / Q1–Q9 (the six laws are otherwise verbatim, and no other v2 rule was rewritten).
- Added `Visual-design capabilities C65–C95 (v3 merge)` — 31 authoritative rule lines, each with its `[src: …]` provenance tag; zero duplicate sentences against C1–C64 or within the new set.
- Added `Visual-design phase map (v3 additions)` — 6 ID-only rows across the same six phases.
- Added gate Q9 to the quality-bar table and its justification prose; updated the gate-count wording (eight → nine), the GATE action (Q1–Q8 → Q1–Q9) and the GATE exit gate (all eight → all nine).
- Extended three existing registry rows in place (`pbakaus/impeccable@impeccable`, `leonxlnx/taste-skill@design-taste-frontend`, `modern-web-guidance`); no new source ids, total still 55.
- Added five dated source pins in a new `Visual-design source pins (v3, 2026-11-28)` subsection; all v2 pin rows untouched.
- Appended the v3 evidence appendix: 24-row gap ledger, 77-candidate dedupe table with both dropped overlaps named, dated source-to-rule map, counts table and conflict-rule decision log.
- No v2 rule text removed; no rule, phase row, pin, gate or ledger duplicated.

## VERIFY output (pasted verbatim)

```
$ cd /home/xlegion ; cmp -s Work/god-tier-website/SKILL.md .hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md ; echo $?
0
BYTE_IDENTICAL=YES
YAML_OK name=god-tier-website | version=3.0 | description=Use for award-tier website builds. One six-phase flow.
4ab9f1895d159b91547a2f2bf3d2f51303315a850f0b75503cd04a98521c22b7  Work/god-tier-website/SKILL.md
4ab9f1895d159b91547a2f2bf3d2f51303315a850f0b75503cd04a98521c22b7  .hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md
```

```
BYTES work/profile: 86228 86228 | equal: True
FRONTMATTER_OK keys= ['description', 'license', 'metadata', 'name']
  name= god-tier-website | version= 3.0 | description= Use for award-tier website builds. One six-phase flow.
C_RULES_COUNT= 95 | contiguous 1..95: True
Q_GATES_COUNT= 9 | ids: 1,2,3,4,5,6,7,8,9
DUPLICATE_C_RULE_SENTENCES= 0 []
NEW_RULES_C65_C95_EXACT_ONCE= True
  phase map header: 1
  new-rules header: 1
  pins header: 1
  gap ledger header: 1
  dedup header: 1
  source map header: 1
  counts header: 1
  gap count line: 1
  v3 marker: 1
Q9_ROW_EXACT_ONCE= True
REGISTRY_ROWS= 55
REGISTRY_EXTENDED_ROWS_OK=3 | ROW_COUNT_UNCHANGED=55
V3_PIN_ROWS= 5
ALL_CHECKS_PASSED
```

## Open items inherited from the synthesis (not merge failures)

- C76 (semantic z-index) is dated 2026-05-28 and absent from HEAD v4.11.1; it is issued with `[G]` and needs pinned-release re-verification before it binds.
- `draw.mjs` and `inspect.mjs` are deferred build decisions, explicitly not covered.
- Q9 is newly added; four gated volatile MWG guides were not issued; cross-document View Transitions Firefox support remains contested and routes to C56 detection.
- Neither path is inside a version-control work tree, so no staging or commit was possible and none was attempted. `universal-super-skill-forge` was not touched.
