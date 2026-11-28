# Final re-verification — verify-2 (attempt mark #db1619)

Independent re-check after the parent's two 403 npmjs.com replacement edits and the
installed/project resync. Read-only on every file; the only file written in the
shared workspace is this report.

CRITERION: universal-skill met — `skill_view(name='universal-super-skill-forge')` returns success:true, readiness_status:available, path `guide/universal-super-skill-forge/SKILL.md`; the loaded body has all six phases (`## 1 — DISCOVER` … `## 6 — SHIP`, lines 55/71/89/106/122/139) plus `## A/B comparison protocol (controlled variables)` at line 191. Domain-agnostic wording ("any domain", "data pipelines, release engineering, legal review") and an eight-step controlled with/without A/B protocol are present.

CRITERION: god-tier-merged met — `skill_view(name='god-tier-website')` returns success:true, readiness_status:available, path `creative/god-tier-website/SKILL.md`, version 2.0. Direct grep on the installed file: 24 authoritative `C41`–`C64` lines (24 unique IDs), Q7 and Q8 gate rows at lines 193/194, 35 dated URL-bearing creative-web version pins, 11 URL-bearing creative-web registry addition rows. All 35 pin rows carry a date/status and a URL; all 11 registry rows carry a URL.

CRITERION: sources met — Independent union audit extracted every unique http(s) URL from the three research files (`generative-craft.md`, `motion-gsap.md`, `threejs-shaders.md`), `synthesis.md`, both draft SKILL.md files, both installed SKILL.md files and all three project-copy SKILL.md files: 72 real unique URLs across 30 hosts, 72/72 return 200/301/302 (curl -L), 0 non-acceptable, 0 bot-walled domains encountered. One bare `https://` string is an extraction artifact, excluded explicitly, not silently passed. `npmjs.com/package` count = 0 in all eight checked files; the three registry pins return 200 (literal output below). All 35 pins dated+URL and 11 registry rows URL-bearing; no stale "37 pins" claim remains in the source docs. `verify.md` and `verify-final.md` were excluded from the URL audit as historical records, per instruction.

CRITERION: verified met — This separate node ran every check with literal output: both `skill_view` calls succeeded, the installed god-tier counts match the required C41–C64/Q7/Q8/35/11, no 403-causing npm URL survives in any deliverable or copy, and 72/72 cited URLs are retrievable. All four goal criteria therefore have command evidence from a verifier node. No A/B build, field metric, or contested-claim re-adjudication was attempted; those were never verification-criterion requirements.

## Literal command outputs

### Both skill_view outcomes

```
skill_view(name='god-tier-website')
{"success": true, "name": "god-tier-website", "description": "Use for award-tier website builds. One six-phase flow.",
 "path": "creative/god-tier-website/SKILL.md",
 "skill_dir": "/home/xlegion/.hermes/profiles/omh-tui/skills/creative/god-tier-website",
 "readiness_status": "available", "setup_needed": false,
 "metadata": {"tags": ["website","ui","ux","frontend","design-system","accessibility","wcag","award-tier"],
              "retrieval_date": "2026-11-27", "evidence_key": "E=observed I=inference G=gap", "version": "2.0"}}

skill_view(name='universal-super-skill-forge')
{"success": true, "name": "universal-super-skill-forge",
 "description": "Use when merging domain skills into one super skill.",
 "path": "guide/universal-super-skill-forge/SKILL.md",
 "skill_dir": "/home/xlegion/.hermes/profiles/omh-tui/skills/guide/universal-super-skill-forge",
 "readiness_status": "available", "setup_needed": false,
 "metadata": {"tags": ["skills","synthesis","dedup","six-phase","evidence","ab-compare","meta-skill","domain-agnostic"],
              "retrieval_date": "2026-11-27", "evidence_key": "E=observed I=inference G=gap C=contested"}}
```

### Installed god-tier counts

```
$ INST=/home/xlegion/.hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md
$ grep -cE '^[0-9]+\. C(4[1-9]|5[0-9]|6[0-4]) —' "$INST"
24
$ grep -oE '^([0-9]+)\. C(4[1-9]|5[0-9]|6[0-4])' "$INST" | grep -oE 'C[0-9]+' | sort -u | wc -l
24
$ grep -nE '^\| Q[78] \|' "$INST" | cut -c1-40
193:| Q7 | Creative-web GPU & shader int
194:| Q8 | Motion & interaction fidelity
$ awk '/### Creative-web version pins/{f=1;next}/^## /{f=0} f && /^\| / && /https?:\/\// && !/Component \| Pin/{n++} END{print n}' "$INST"
35
$ awk '/### Creative-web registry additions/{f=1;next}/^## /{f=0} f && /^\| / && /https?:\/\// && !/Source skill id \| Phase/{n++} END{print n}' "$INST"
11
```

### 403-causing URL scan (npmjs.com/package)

```
$ for f in <three deliverables> <installed god-tier> <installed universal> <project copies>; do grep -c 'npmjs\.com/package' "$f"; done
0  /home/xlegion/Work/sota-creative-web/motion-gsap.md
0  /home/xlegion/Work/sota-creative-web/synthesis.md
0  /home/xlegion/Work/sota-creative-web/god-tier-v2/SKILL.md
0  /home/xlegion/.hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md
0  /home/xlegion/.hermes/profiles/omh-tui/skills/guide/universal-super-skill-forge/SKILL.md
0  /home/xlegion/Work/god-tier-website/SKILL.md
0  /home/xlegion/Work/god-tier-website/research/creative-web/god-tier-v2/SKILL.md
0  /home/xlegion/Work/god-tier-website/research/creative-web/universal/SKILL.md
```

### URL audit summary (11 files; three research + synthesis + draft/installed/project SKILL.md)

```
FILES_AUDITED 11
raw http(s) occurrences 347
unfiltered unique 73 | real unique 72
artifact excluded: ['https://']        <- bare scheme, not a URL
UNIQUE_URLS 72
distinct hosts 30: agentgid.com(1) annnimate.com(2) artofstyleframe.com(1) caniuse.com(2)
cssvg.com(1) design.ainurhq.com(1) developer.chrome.com(1) developer.mozilla.org(3)
drafts.css-houdini.org(1) empire-ui.com(1) exhibita.design(1) github.com(16) gsap.com(4)
motion.dev(2) processingfoundation.org(2) r3f.docs.pmnd.rs(2) registry.npmjs.org(3)
svg.dog(1) threejs.org(2) web-platform-dx.github.io(1) web.dev(1) webdevpuneet.com(1)
whichtool.fyi(1) www.awwwards.com(2) www.cssdesignawards.com(2) www.mironsoft.de(1)
www.rivemasterclass.com(1) www.skills.sh(9) www.utsubo.com(2) www.w3.org(4)
ACCEPTABLE_2xx_3xx 72
NOT_ACCEPTABLE 0
BOT_WALLED_UNOBSERVED none
```

Each URL was fetched as `curl -sS -L -o /dev/null -w '%{http_code}' --max-time 25 --connect-timeout 8 <url>`
with 14 concurrent workers; a code in {200,301,302,303,307,308} counted as retrievable.

### Literal curl for the three replacement pins

```
$ curl -o /dev/null -w "%{http_code}" https://registry.npmjs.org/gsap/3.15.1
  -> 200
$ curl -o /dev/null -w "%{http_code}" https://registry.npmjs.org/motion/latest
  -> 200
$ curl -o /dev/null -w "%{http_code}" https://registry.npmjs.org/framer-motion/11.13.1
  -> 200
```

The replacements are present in both edited research files, the v2 draft and the installed SKILL.md, e.g.:
`| motion (Framer Motion) | 14.14.0 | https://registry.npmjs.org/motion/latest |` and
`| framer-motion (legacy alias) | 11.13.1 | https://registry.npmjs.org/framer-motion/11.13.1 |`.

### Pin/registry completeness and universal phases

```
$ awk '... v2 pins section ...' -> (no output)   # all 35 rows dated + URL
$ awk '... v2 registry additions ...' -> (no output)  # all 11 rows URL-bearing
$ grep -rn '37 new dated pins\|37 dated pins\|37 pins' <4 research docs + both drafts> -> none found
$ grep -nE '^## [1-6] — |^## A/B comparison protocol' <installed universal SKILL.md>
55:## 1 — DISCOVER
71:## 2 — DECIDE
89:## 3 — DESIGN
106:## 4 — BUILD
122:## 5 — GATE
139:## 6 — SHIP
191:## A/B comparison protocol (controlled variables)
```

## Still open / not attempted

- No A/B build or field-CWV/screen-reader measurement was run; the universal skill's A/B protocol is a documented procedure, not evidence of an executed comparison.
- Contested claims (install counts, spec-state conflict, license wording) remained [C] and were excluded from binding decisions; not re-adjudicated here.
- `git status --short` / `git diff HEAD` returned `fatal: not a git repository` for `/home/xlegion/Work/sota-creative-web`; no staging or commit was possible, and no `-A` / `.` / `-a` / stash was used.
