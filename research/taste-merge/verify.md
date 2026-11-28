# Verify v3 — three-source merge (god-tier-taste-merge-4/verify-v3)

Independent verification node. No SKILL.md was modified. All findings below are command evidence, not producer claims. Date of checks: 2026-11-28 environment.

## SCOPE / METHOD
- Read: `/home/xlegion/Work/god-tier-website/research/taste-merge/{impeccable,design-taste,modern-web-guidance,synthesis,merge-report}.md`; both installed/project `SKILL.md` copies; the four producer dag handoffs; `author-v3.md`.
- Checks: `skill_view`, `cmp`/`sha256sum`/`wc`, Python structural parse against the on-disk installed SKILL.md, `curl` HTTP status sample, live MWG catalog via `npx -y modern-web-guidance@latest list --json`, v2 rule-text diff against three v2 snapshots.
- Wrote only this file and the requested dag handoff. No git work tree exists at `/home/xlegion` or `/home/xlegion/Work/god-tier-website` (`git rev-parse` → fatal "not a git repository"), so nothing was staged/committed.

## skill_view result (verbatim envelope, installed skill)
```
success: true
name: god-tier-website
description: Use for award-tier website builds. One six-phase flow.
path: creative/god-tier-website/SKILL.md
skill_dir: /home/xlegion/.hermes/profiles/omh-tui/skills/creative/god-tier-website
metadata: tags=[website, ui, ux, frontend, design-system, accessibility, wcag, award-tier], retrieval_date=2026-11-27, evidence_key=E=observed I=inference G=gap, version=3.0
setup_needed: false
setup_skipped: false
readiness_status: available
frontmatter parsed: version 3.0; name/license/description/tags/evidence key intact; trigger "Use for award-tier website builds. One six-phase flow." unchanged.
```
Full 86,228-byte SKILL.md content was returned by `skill_view` and parsed in the structural checks below.

## Byte identity (literal output)
```
cmp -s <installed> <project>; echo $?   ->   cmp_exit=0
sha256sum both  ->  4ab9f1895d159b91547a2f2bf3d2f51303315a850f0b75503cd04a98521c22b7  (both)
wc -l -c both   ->   748  86228 (both)
```
Installed copy loads via `skill_view`; project copy is byte-identical (same SHA-256), so it carries the same loadable frontmatter/content.

## Rule counts / structure (literal output from on-disk parse)
```
C_RULES_TOTAL= 95
C_CONTIGUOUS_1_95= True
C_IDS_MULTIPLE_DEF_LINES= []
C65_C95_ALL_PRESENT= True
Q_GATE_IDS= [1, 2, 3, 4, 5, 6, 7, 8, 9]
Q_CONTIGUOUS_1_9= True
R_IDS= 1..21 COUNT= 21
D_IDS= 1..7 COUNT= 7
V2_C1_C64_ALL= True
V2_Q1_Q8_ALL= True
C65_C95_DEFINED_COUNT= 31
C65_C95_WITH_DATED_SRC= 31 / 31
MISSING_DATED_SRC= []
C_RULE_TEXT_DUPLICATES= 0
GAP_LEDGER_ROWS= 24
GAP_STATUSES= {'OPEN': 3, 'HANDLED': 4, 'EXCLUDED': 4, 'COVERED': 4, 'RESOLVED': 5, 'DEFERRED': 3, 'DONE': 1}
COVERED_ROWS_WITHOUT_RULE_ID= []
COUNT_LINE= ['Count: **24 gaps** (0 falsely marked covered ... )']
REGISTRY_NPX_ROWS= 20  REGISTRY_OMH_ROWS= 24  (55 total; 3 extended noted; 0 new ids)
V3_PIN_ROWS= 5
PHASE_MAP_ROWS= 6
Q9_ROW_COUNT= 1 ; Q9_GATE_TEXT_PRESENT= True ; NINE_GATES_TEXT= True
HEADER_UNIQUE[Visual-design capabilities C65]=1 ; [gap ledger]=1 ; [dedup table]=1 ; [source-to-rule map]=1 ; [source pins]=1 ; [counts]=1
V3_MARKER_COUNT= 1 ; GAP_COUNT_LINE= 1
```
Per-rule dated `[src: …]` tags (all present, literal):
```
C65 [src: I1, 2026-11-28] ; C66 [I2 2026-11-28] ; C67 [I3 2026-11-28] ; C68 [taste 1, V1 2026-05-25 / V2 2026-10-26 / S1 2026-11-28] ; C69 [taste 2, V1 2026-05-25] ; C70 [taste 4, V2 2026-10-26] ; C71 [taste 5, V1 2026-05-25] ; C72 [taste 11, V1 2026-05-25 / V2 2026-10-26] ; C73 [I4 2026-11-28 + MWG F15 2026-11-28] ; C74 [taste 10, V1 2026-05-25 + MWG F15.3 2026-11-28] ; C75 [I6 2026-11-28 + taste 8 V1/V2] ; C76 [I5, commit 9ffd321 2026-05-28] ; C77 [MWG F1, 2026-11-28] ; C78 [MWG F2 + F16.2, 2026-11-28] ; C79 [MWG F3, 2026-11-28] ; C80 [MWG F4, 2026-11-28] ; C81 [MWG F5, 2026-11-28] ; C82 [MWG F6, 2026-11-28] ; C83 [MWG F7, 2026-11-28] ; C84 [MWG F8, 2026-11-28] ; C85 [MWG F9 + F10, 2026-11-28] ; C86 [MWG F11, 2026-11-28] ; C87 [MWG F12, 2026-11-28] ; C88 [MWG F13 + F14, 2026-11-28] ; C89 [MWG F16.1/.3/.4, 2026-11-28] ; C90 [MWG F17, 2026-11-28] ; C91 [I7, 2026-11-28] ; C92 [I8, 2026-11-28] ; C93 [taste 6, V2 2026-10-26] ; C94 [taste 9, S1 2026-11-28 / V1 / V2] ; C95 [taste 12, V1 2026-05-25 / V2 2026-10-26]
```
Specialty coverage of the 31 new rules: impeccable → C65,C66,C67,C73,C75,C76,C91,C92 (8); design-taste-frontend → C68,C69,C70,C71,C72,C74,C75,C93,C94,C95 (10); modern-web-guidance → C73,C74,C77–C90 (14 consolidated families). All three specialties present, each with a dated source.

## "No v2 rule lost" — real v2 snapshot diff (literal output)
```
v2 snapshot creative-web/god-tier-v2 (version=2.0, C=64 R=21 D=7): C/R/D rules with changed or missing text in v3: [] [] []
v2 snapshot backups/20261128T012125 (C=40 R=21 D=7): all v2 rule texts present in v3
v2 snapshot sota-creative-web/god-tier-v2 (version=2.0, C=64 R=21 D=7): [] [] []
Q1-Q8 gate rows identical text: {'Q1': True,...,'Q8': True}
V2_FLOW_PHASE_ROWS= 12 ALL_PRESENT_IN_V3= True
```

## Sources retrievable — URL status sample (literal output, curl HTTP codes)
```
200  https://www.skills.sh/pbakaus/impeccable/impeccable
200  https://raw.githubusercontent.com/pbakaus/impeccable/HEAD/.agents/skills/impeccable/SKILL.md
200  https://github.com/pbakaus/impeccable/commit/9ffd3211d554783a010273fe0a34239f5df51fcb
200  https://raw.githubusercontent.com/leonxlnx/taste-skill/e96625ecb815/skills/taste-skill/SKILL.md
200  https://raw.githubusercontent.com/leonxlnx/taste-skill/56f8305988da/skills/taste-skill/SKILL.md
```
These 5 URLs are exactly the v3 source pins. All 5 dated source URLs retrievable (HTTP 200).

## MWG live-catalog check (independent, literal output)
```
npx -y modern-web-guidance@latest list --json  ->  exit=0, bytes=42475
CATALOG_ID_COUNT= 210
GUIDE_ID_LINES= 57 UNIQUE= 57
SELECTED_IDS_NOT_IN_LIVE_CATALOG= []
Rule_LINES= 57 Quote_LINES= 57 Fallback_LINES= 57 Policy_LINES= 57
GATED apply-webgl-shaders / interactive-content-in-3d-scenes / export-html-media-from-canvas / custom-text-decorations : in_catalog=True (ids exist; bodies gated, not issued)
```
Research-mwg's "210 live ids, 57 selected ids all live, 57 quotes/fallbacks/policies" claim is independently corroborated. (Verbatim quote text was not re-fetched guide-by-guide; ids and structure were.)

## Producer review-focus findings
- research-impeccable (impeccable.md): 8 capabilities I1–I8 mapped to new rules; each has a dated src tag; source URLs retrievable. C76 correctly carries `[G]` — literal rule absent from HEAD v4.11.1, dated 2026-05-28 commit; documented in gap ledger row 1 as OPEN. No claim it is present-tense v4.11.1. No failing check.
- research-taste (design-taste.md): genuine delta over C1–C64 and impeccable; v1/v2 contradictions resolved via brief-precedence (gaps 6–10); dated pins; v2.2 shipped body treated as authoritative. Rows 3 and 7 correctly deferred as build decisions. No failing check.
- research-mwg (modern-web-guidance.md): 210 live ids corroborated; all 57 selected guide ids live; 57 quotes/fallbacks/policies present; 4 gated volatile guides withheld; fallback policy tied to C56/D3/R7/Q5/Q8. No failing check.
- synthesize (synthesis.md): 77 candidates reconciled, 31 net new rule texts, 2 dropped overlaps named (taste 3→C8/build; taste 7→Q1/Q3/Q4/build), 0 invented source ids (only 3 existing registry ids extended), no COVERED row without a rule id. Independently re-verified: C_RULE_TEXT_DUPLICATES=0, COVERED_ROWS_WITHOUT_RULE_ID=[]. No failing check.
- author-v3 (both SKILL.md + merge-report.md): frontmatter loads (skill_view), no v2 rule lost (snapshot diff), no duplicated text, both copies byte-identical. No failing check.

## CRITERION lines
CRITERION three-source-merge #c2daaa: met - Python parse of installed SKILL.md: C65_C95_DEFINED_COUNT=31, C65_C95_WITH_DATED_SRC=31/31, IDs contiguous unique; dated src tags cover impeccable (C65–C67,C73,C75,C76,C91,C92), design-taste (C68–C72,C74,C75,C93–C95) and MWG (C73,C74,C77–C90); source-to-rule map and 5 dated pins present.
CRITERION no-gap-coverage #c2daaa: met - PHASE_MAP_ROWS=6, Q9_ROW_COUNT=1 with justification, GAP_LEDGER_ROWS=24 with statuses summing 24 and COVERED_ROWS_WITHOUT_RULE_ID=[], C_RULE_TEXT_DUPLICATES=0; all v2 C/R/D/Q texts and 12 phase rows preserved in one skill file.
CRITERION merged-skill-verified #c2daaa: met - Independent node: skill_view loads installed copy (version 3.0, description intact, readiness available); cmp_exit=0 and equal SHA-256 across installed/project copies; counts/sources consistent (C1–C95, Q1–Q9, 55 registry rows, 5 pins); 5/5 pinned URLs HTTP 200 and live MWG catalog 210 ids with all 57 selected guide ids present.

## Remaining gaps (inherited, honestly documented — not criterion failures)
1. C76 (semantic z-index) dated 2026-05-28, `[G]`, absent from HEAD v4.11.1; needs pinned-release re-verification before binding (gap ledger row 1, OPEN).
2. `draw.mjs` (taste row 3) and `inspect.mjs` (taste row 7) deferred build decisions, explicitly not covered (rows 11–12).
3. Four gated volatile MWG guides withheld (no opt-in run), no rule issued (row 16, OPEN); live ids exist but bodies unavailable.
4. Cross-document View Transitions Firefox support contested (guide Firefox 144 vs SKILL "not shipped"); routed to C56 detection + plain-navigation fallback (row 20, OPEN).
5. Narrow scroll/gesture recipes and ~25 component recipes deliberately not issued to avoid duplication (rows 17–18).
6. No git work tree at either copy path; no staging/commit performed.
7. PyYAML not available for an independent frontmatter parse; frontmatter-load evidence is `skill_view`'s successful parse (version 3.0, description intact). Full source bodies not re-fetched verbatim guide-by-guide; id/link retrievability and structure were checked.

## Producer attribution for failing checks
No check failed. No producer attribution required (`unattributed` list empty).
