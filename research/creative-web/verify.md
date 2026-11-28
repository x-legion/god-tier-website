# Verification report — sota-creative-web-v2/verify (attempt mark #30fd7e)

Read-only audit. Neither SKILL.md was modified. Producer handoffs read first: `author-god-tier.md` and `author-universal.md` in the DAG runtime dir were both present.

CRITERION: universal-skill unmet — `/home/xlegion/Work/sota-creative-web/universal/SKILL.md` exists (219 lines) with valid YAML frontmatter (Ruby `YAML.safe_load` → Hash; name `universal-super-skill-forge`, description `Use when…`, 52 chars, license MIT) and all six phases plus A/B protocol (6 `Entry gate:`, 6 `Exit gate:`, `## A/B comparison protocol` present, domain-agnostic wording naming creative web / data pipelines / release engineering / legal review / "any field"); but `skill_view(name='universal-super-skill-forge')` returned `Skill 'universal-super-skill-forge' not found.` and `hermes skills list` did not list it, so "loads as a Hermes skill" was not observed.

CRITERION: god-tier-merged unmet — the installed `/home/xlegion/.hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md` loads (`skill_view` success) but is the pre-merge file: 330 lines, C rules = C1–C40 only, Q gates Q1–Q6 only, 0 `https://` URLs, no creative version-pin section, no creative registry additions. The merged v2 at `/home/xlegion/Work/sota-creative-web/god-tier-v2/SKILL.md` does contain 24 C41–C64 rules, 11 new registry rows, 35 dated pin rows and Q7/Q8, but it is an un-installed draft, not the installed skill named by the criterion.

CRITERION: sources unmet — research files carry 74 unique URLs; 35/35 v2 pin rows have a date/status cell and a source URL, 11/11 new registry rows have a source URL, and all 24 C41–C64 texts match synthesis verbatim. But of 74 cited URLs, 71 were observed retrievable after retries and the exact cited URL `https://www.npmjs.com/package/gsap/v/3.15.1` returned HTTP 403 under both urllib and web_extract (the version/date is corroborated by `https://www.npmjs.com/package/gsap` and `https://registry.npmjs.org/gsap/3.15.1`, neither of which is the cited URL). Synthesis claims "37 new dated pins"; its §3 table and v2 contain 35; the universal skill repeats the 37 figure. "Every … retrievable" is therefore not established.

CRITERION: verified unmet — this separate node ran the checks below; the outcome is that criteria universal-skill, god-tier-merged and sources are unmet, so no separate-node confirmation that both skills load and all criteria are met exists. Observed load success applies only to the unmerged installed god-tier skill.

## Required VERIFY commands and literal outputs

### 1. SKILL.md inventory

```
$ python3 -c "import pathlib; [print(p, p.stat().st_size) for p in pathlib.Path('/home/xlegion/Work/sota-creative-web').rglob('SKILL.md')]"
/home/xlegion/Work/sota-creative-web/universal/SKILL.md 18017
/home/xlegion/Work/sota-creative-web/god-tier-v2/SKILL.md 52762
```

### 2. YAML frontmatter check

Shell Python has no PyYAML (`python3 -c "import importlib.util; print(importlib.util.find_spec('yaml'))"` → `None`), so the check used Ruby's real YAML parser:

```
$ ruby -ryaml -e 'ARGV.each { |f| s=File.read(f); parts=s.split(/^---\s*$/); y=YAML.safe_load(parts[1]); puts "#{f}: parsed=#{y.class} name=#{y["name"]} description=#{y["description"]} desc_len=#{y["description"].length} starts_Use_when=#{y["description"].start_with?("Use when")} license=#{y["license"]} metadata_keys=#{y["metadata"].keys.join(",")}" }' /home/xlegion/Work/sota-creative-web/universal/SKILL.md /home/xlegion/Work/sota-creative-web/god-tier-v2/SKILL.md
/home/xlegion/Work/sota-creative-web/universal/SKILL.md: parsed=Hash name=universal-super-skill-forge description=Use when merging domain skills into one super skill. desc_len=52 starts_Use_when=true license=MIT metadata_keys=tags,retrieval_date,evidence_key
/home/xlegion/Work/sota-creative-web/god-tier-v2/SKILL.md: parsed=Hash name=god-tier-website description=Use for award-tier website builds. One six-phase flow. desc_len=54 starts_Use_when=false license=MIT metadata_keys=tags,retrieval_date,evidence_key,version
```

Structural preamble check (also run):

```
$ python3 -c "import pathlib,re; files=[...]; [print(p, 'frontmatter_delimiters=' ... ) for p in files]"
/home/xlegion/Work/sota-creative-web/universal/SKILL.md frontmatter_delimiters= True keys= ['name: universal-super-skill-forge', 'description: Use when merging domain skills into one super skill.', 'license: MIT', 'metadata:'] closing_line= 9
/home/xlegion/Work/sota-creative-web/god-tier-v2/SKILL.md frontmatter_delimiters= True keys= ['name: god-tier-website', 'description: Use for award-tier website builds. One six-phase flow.', 'license: MIT', 'metadata:'] closing_line= 10
```

## Load checks (literal invocations and observed output)

```
skill_view(name='god-tier-website')   -> success:true, name god-tier-website, readiness_status available, path creative/god-tier-website/SKILL.md
skill_view(name='universal-super-skill-forge') -> success:false, error "Skill 'universal-super-skill-forge' not found."
$ hermes skills list 2>&1 | python3 -c "import sys; d=sys.stdin.read(); print('universal-super-skill-forge' in d, 'god-tier-website' in d); ..."
False True
│ god-tier-website       │ creative             │ local    │ local   │ enabled │
total_lines: 250
$ hermes skills inspect /home/xlegion/Work/sota-creative-web/universal/SKILL.md 2>&1 | ...
Error: Could not find '/home/xlegion/Work/sota-creative-web/universal/SKILL.md' in any source.
$ hermes skills inspect god-tier-website 2>&1 | ...
Error: No skill named 'god-tier-website' found in any source.
```

`hermes skills inspect` resolves registry identifiers, not local paths, so its failure is not used as a load verdict; `skill_view` (Hermes' skill loader) and `hermes skills list` are the load evidence used.

## Installed-vs-v2 comparison (literal command and output)

```
$ python3 -c "import pathlib,re; p=pathlib.Path('/home/xlegion/.hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md'); t=p.read_text(); print('installed lines',len(t.splitlines()),'C41-C64 ids',sorted(set(re.findall(r'\bC(?:4[1-9]|5\d|6[0-4])\b',t))),'creative version pins section','### Creative-web version pins' in t,'creative registry additions','Creative-web registry additions' in t,'https URLs',t.count('https://'),'C rules',len(re.findall(r'^\d+\. C\d+ — ',t,re.M)),'Q gates',re.findall(r'^\| (Q\d+) \|',t,re.M))"
installed lines 330 C41-C64 ids [] creative version pins section False creative registry additions False https URLs 0 C rules 40 Q gates ['Q1', 'Q2', 'Q3', 'Q4', 'Q5', 'Q6']
```

## v2 content / unique-id audit (literal command and output)

```
$ python3 -c "import pathlib,re; p=...god-tier-v2/SKILL.md; t=p.read_text(); ids=[int(m.group(1)) for m in re.finditer(r'^\d+\. C(\d+) — ',t,re.M)]; print(...); reg=...; ..."
C ids: 64 unique: 64 C41-64 complete: True
registry base rows: 45 addition rows: 12
unique source ids: 56 dupes: ['Source skill id']
pin rows: 46
```

(45/12/56/46 counts include table header rows; data rows are 44 base registry + 11 additions = 55 unique ids including no duplicates, and 35 v2 pin rows. Header row `Source skill id` is not a source id.)

```
$ python3 -c "... v2 pin rows ...; reg additions ...; universal phases ..."
v2 pin rows: 35 all have date/status: True all have https: True
v2 new registry rows: 11 all have source URL: True
universal six phases: ['## 1 — DISCOVER', '## 2 — DECIDE', '## 3 — DESIGN', '## 4 — BUILD', '## 5 — GATE', '## 6 — SHIP']
universal A/B: True entry/exit counts: 6 6
universal domains named: ['creative web', 'data pipelines', 'release engineering', 'legal review', 'any field']
$ python3 -c "... synthesis C41-64 vs v2 ... verbatim ... lane-local ids ..."
synthesis C41-64: 24 v2 C41-64: 24 same id set: True
verbatim text mismatches: 0 []
threejs-shaders.md canonical C41-64 refs: 10 lane-local ids: 0
generative-craft.md canonical C41-64 refs: 0 lane-local ids: 0
motion-gsap.md canonical C41-64 refs: 0 lane-local ids: 10
$ python3 -c "... v2 canonical rule texts duplicated ..."
v2 canonical rule texts duplicated: []
$ python3 -c "... synthesis pin rows ... count claims ..."
synthesis pin rows: 35
count claims: ['37 new dated pins'] ['HANDOFF: draft complete — 24 new rules C41–C64, 11 new registry rows, 37 new dated pins, Q7/Q8, 18 overlap rows, and all contested claims excluded; verification command results recorded in the handoff file.']
```

## URL retrievability audit (literal command and output)

```
$ python3 -c "
import pathlib,re,urllib.request,concurrent.futures
base=pathlib.Path('/home/xlegion/Work/sota-creative-web')
urls=set()
for n in ['threejs-shaders.md','motion-gsap.md','generative-craft.md','synthesis.md']:
    urls.update(re.findall(r'https?://[^\s)\]|>]+',(base/n).read_text()))
urls=sorted(urls)
def check(u):
    try:
        r=urllib.request.urlopen(urllib.request.Request(u,headers={'User-Agent':'Mozilla/5.0'}),timeout=7)
        return (u,r.status)
    except Exception as e:
        return (u,type(e).__name__+':'+str(getattr(e,'code','')))
with concurrent.futures.ThreadPoolExecutor(max_workers=12) as ex:
    res=list(ex.map(check,urls))
ok=[r for r in res if isinstance(r[1],int) and 200<=r[1]<400]
bad=[r for r in res if r not in ok]
print('unique_urls_checked',len(res),'reachable_2xx3xx',len(ok),'not_reachable',len(bad))
print('NOT_REACHABLE:')
for u,s in bad: print(s,u)
"
unique_urls_checked 74 reachable_2xx3xx 62 not_reachable 12
NOT_REACHABLE:
URLError: https://'`
TimeoutError: https://github.com/LottieFiles/motion-design-skill
TimeoutError: https://github.com/anthropics/skills
TimeoutError: https://github.com/coroboros/research/blob/main/articles/award-winning-websites-2025-2030/winners/awwwards-2026-winners.md
TimeoutError: https://github.com/emilkowalski/skills
TimeoutError: https://github.com/gokayfem/shader-skills
HTTPError:404 https://github.com/gokayfem/shader-skills.
TimeoutError: https://github.com/greensock/GSAP/releases/tag/3.15.0
TimeoutError: https://github.com/pmndrs/react-three-fiber/releases
HTTPError:403 https://www.npmjs.com/package/framer-motion/v/11.13.1
HTTPError:403 https://www.npmjs.com/package/gsap/v/3.15.1
HTTPError:403 https://www.npmjs.com/package/motion
```

Two entries are extraction artifacts (`https://'`` from inline-code quoting and a trailing-dot URL). Retried through `web_extract`:

```
web_extract(urls=["https://www.npmjs.com/package/gsap/v/3.15.1","https://www.npmjs.com/package/motion","https://www.npmjs.com/package/framer-motion/v/11.13.1","https://github.com/gokayfem/shader-skills","https://github.com/pmndrs/react-three-fiber/releases"], char_limit=2000)
-> gsap version URL: error "HTTP 403 from origin"; other 4: retrieved (motion 14.14.0, framer-motion 11.13.1, gokayfem 197 functions/21 modules, R3F v10 alpha.6)
web_extract(urls=["https://github.com/greensock/GSAP/releases/tag/3.15.0","https://github.com/LottieFiles/motion-design-skill","https://github.com/anthropics/skills","https://github.com/emilkowalski/skills","https://github.com/coroboros/research/blob/main/articles/award-winning-websites-2025-2030/winners/awwwards-2026-winners.md"], char_limit=2000)
-> all 5 retrieved (GSAP release published 2026-04-13T13:08:30Z; other four pages returned content)
web_extract(urls=["https://registry.npmjs.org/gsap/3.15.1","https://www.npmjs.com/package/gsap"], char_limit=1200)
-> both retrieved; package page shows 3.15.1 published 2026-11-04
```

After retries: 71/74 unique cited URLs observed retrievable, 1 real failure (the exact GSAP version URL), 2 extraction artifacts.

## Counts

| Item | Count | Source |
|---|---|---|
| Research files | 4 | `search_files` found 8 entries (2 dirs, 2 SKILL.md, 4 .md) |
| Research lines | 213 + 231 + 133 + 227 | `read_file` / line-count script |
| Unique cited URLs | 74 | URL regex over 4 research files |
| Retrievable cited URLs | 71 (after retries) | urllib + web_extract |
| New canonical rules | 24 (C41–C64), 24/24 verbatim, ids unique | synthesis vs v2 comparison |
| Canonical C ids in v2 | 64 unique | v2 id audit |
| R / D / Q ids in v2 | 21 / 7 / 8 | v2 id audit |
| Phase headings in v2 | 6 | v2 id audit |
| Registry rows | 44 base + 11 new = 55, no duplicate source ids | v2 registry audit |
| Version pins | 35 v2 rows, 35/35 dated + URL | v2 pin audit |
| Universal skill | 219 lines, 6 phases, 6 entry + 6 exit gates, A/B protocol | read_file + scripts |
| Installed god-tier | 330 lines, 40 C rules, 6 Q gates, 0 URLs | installed-file audit |

## Open gaps

- No installed/loadable universal skill and no installed v2 god-tier; both exist only as workspace files.
- Exact GSAP pin URL returns 403 to both fetchers; the fact is retrievable from two alternate URLs, not the cited one.
- Pin count discrepancy: synthesis handoff and universal skill say 37 new dated pins; synthesis §3 and v2 have 35.
- Producer handoffs claim 25.7K/24.5K install counts, 15–30× compute multipliers and spec-state claims [C]; these remain contested and were not re-verified for this gate.
- `hermes skills inspect` cannot validate local paths; no CLI path-load command was found within this read-only scope.

## Failing-check provenance (by declared write_scope, not proven cause)

- universal-skill: `author-universal` — `/home/xlegion/Work/sota-creative-web/universal/SKILL.md` (authored but not installed/loaded).
- god-tier-merged: `unattributed` — the failing path is the installed profile skill, which is in no producer's declared write_scope; `author-god-tier` owns only the v2 draft path, which passed its own content checks.
- sources: `research-motion` — `motion-gsap.md` holds the 403 GSAP version URL; `synthesize` — `synthesis.md` holds the 37-vs-35 pin-count claim. `author-universal` repeats the 37 figure in its own file.
- verified: `author-universal`, `unattributed`, `research-motion`, `synthesize` — the unmet criteria it reports are the same failures attributed above.

## Not checked

- No build, lint, typecheck, browser or A/B execution: this node's task was read-only artifact verification, not a site build.
- No install/uninstall or runtime mutation was attempted; no SKILL.md was edited.
- No re-fetch of every [C] claim; only cited URLs were probed for HTTP retrievability.

## Commit status

```
$ git -C /home/xlegion/Work/sota-creative-web rev-parse --show-toplevel 2>&1; git -C /home/xlegion rev-parse --show-toplevel 2>&1
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
```

No repository exists, so no staging or commit was possible. Nothing was staged with `-A`, `.` or `-a`; no stash was used.

HANDOFF: verification finished with all four goal criteria unmet on observed evidence: the universal skill has the right structure but does not load as a Hermes skill; the installed god-tier skill still has C1–C40/Q1–Q6 and no merged C41+/registry/pins, while the merged v2 is only a workspace draft; cited research yields 71/74 retrievable URLs with one exact pin URL returning 403 and a 37-vs-35 pin-count mismatch; and this separate node therefore cannot confirm both skills load or that all criteria are met. No SKILL.md was modified; `verify.md` is the only workspace file written, plus the required handoff report in the DAG runtime dir; no commit was possible because neither the workspace nor `/home/xlegion` is a git repository.
