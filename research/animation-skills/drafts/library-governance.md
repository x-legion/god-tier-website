# Library governance and registry delta — animation merge (draft)

Draft only. Neither SKILL.md is edited here; the canonical/installed SKILL.md at
`/home/xlegion/.hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md`
was read for the registry format and stays byte-identical. Sources:
`ANIMATION-SKILLS-2026.md` (dossier, 2026-11-28) and the installed SKILL.md registry.
Every install command below is **documented-only — none was executed**. Evidence marks:
[E] observed in a source page, [G] absent/unverified, [C] self-reported figure (directional
only, never a ship-time claim or pin).

## 1. C101 — library escalation rule (one imperative line)

101. C101 — Before adding any animation runtime (GSAP, Motion, anime.js, three.js/R3F, lottie-web/dotLottie or an equivalent package), record a named native-inadequacy reason for the specific surface need after the C63/C82 native path has been ruled out, attach one official published bundle figure or, when only vendor or self-reported numbers exist, one figure explicitly marked [C] and never pinned as a claim, and provide a tested reduced-motion and no-runtime fallback; Q2 holds budget veto over the addition, and a missing reason, missing figure or missing fallback blocks it. [E] retrieved 2026-11-28 — https://web.dev/articles/animations-and-performance

Dedup (ID references only, no rule text repeated): C101 is not C48/C50 (which scope shaders and
renderer pins, not general animation runtimes), not C63/C82 (which issue the native-first path
C101 defers to), not C57–C62 (which specify GSAP mechanisms once the runtime is admitted), and
not Q2 itself (C101 supplies the evidence Q2 vetoes on). C101 is the single escalation gate;
no existing C/Q rule records a native-inadequacy reason, a bundle figure or a no-runtime fallback
as preconditions for admitting an animation package.

## 2. Registry delta — four NEW rows

Append to the "Creative-web registry additions (v2)" table, in this format (id, phase, rule IDs,
reported count, documented install command, source URL). All four ids are net-new: the baseline
registry (55 rows) contains none of them.

| Source skill id | Phase | Rule | Reported count (direction only) | Documented install command (never executed) | Source URL |
|---|---|---|---|---|---|
| greensock/gsap-skills | DECIDE / BUILD / GATE | C57, C58, C59, C60, C61, C62, C101 | 8 first-party skills [C] | `npx skills add https://github.com/greensock/gsap-skills` | https://github.com/greensock/gsap-skills |
| mehShekari/gsap-motion | GATE | C100, C101 | 22 commands; 30-rule `audit-gsap` [C] | `npx skills add mehShekari/gsap-motion` | https://github.com/mehShekari/gsap-motion |
| tarouco/motion-design-agent-skills | DISCOVER / DECIDE / BUILD / GATE | C101 | 1 plugin with orchestrator, 5 motion workflows, GSAP/LottieFiles references, site-motion gate [C] | `npx --yes skills add tarouco/motion-design-agent-skills -a hermes-agent -g -y` | https://github.com/tarouco/motion-design-agent-skills |
| qualixar/brief2motion | BUILD / GATE | C101 | count [G: none reported in the dossier] | `npx skills add qualixar/brief2motion` | https://github.com/qualixar/brief2motion |

Command provenance (no command executed in drafting): the `greensock/gsap-skills` and
`tarouco/motion-design-agent-skills` commands are quoted verbatim from the dossier Tier 2 table
(rows 1 and 3; the tarouco row is explicitly marked "documented, not executed"). The dossier
prints no command for `mehShekari/gsap-motion` or `qualixar/brief2motion`; those two cells use
the documented ecosystem form `npx skills add <id>` already defined in the installed SKILL.md
registry preamble, with the id and source URL taken from dossier rows 2 and 5 / sources [24] and
[25]. No figure is invented: every count the dossier reports is marked [C], and the one absent
count is marked [G], not estimated.

## 3. EXTEND the existing iart-ai/web-animation-skills row — do NOT add a duplicate row

`iart-ai/web-animation-skills` is **already** a registry row (Creative-web v2 table, installed
SKILL.md line 578). Extend that row in place with rule ID **C100**; do not append a fifth new row
for the same source id. A second row would violate the "one row per source skill id" registry
invariant and the dedup invariant.

Current row:

`| iart-ai/web-animation-skills | BUILD / GATE | C57, C58, C59 | 9 skills; 12.1K total installs | \`npx skills add iart-ai/web-animation-skills\` | https://github.com/iart-ai/web-animation-skills |`

Resulting row after the in-place extension (Rule cell gains `C100`; the count cell gains the `[C]`
marker because both figures are self-reported in dossier source [27] — marker only, no rule text
and no new id; every other cell is unchanged):

`| iart-ai/web-animation-skills | BUILD / GATE | C57, C58, C59, C100 | 9 skills; 12.1K total installs [C] | \`npx skills add iart-ai/web-animation-skills\` | https://github.com/iart-ai/web-animation-skills |`

The install command in that row is unchanged and remains documented-only.

## 4. Pin note — greensock/gsap-skills

`greensock/gsap-skills` has **no release tags observed [G]** in the dossier or the installed
SKILL.md pins; it is therefore **registry-only** (id + documented install command + source URL),
**not a stable pin**. Do not add a version number, do not add it to the Pinned toolchain or the
creative-web version-pins tables, and do not cite a version for it until an upstream tag is
observed. The GSAP version pins that do exist (`GSAP core 3.15.1`, `GSAP 3.15.0 release`,
`GSAP free toolset 3.13`) pin the library, not this skills repo; they are a separate table and
are not duplicated by this row.
