# Skill installer

Package manager: [skills.sh](https://skills.sh/) via `npx skills add <id> -g -y`.
Manifest: `skills.manifest.json` (20 skills, retrieved from skills.sh on 2026-11-27).

## Commands

```bash
bash install.sh                 # dry run (default, changes nothing)
bash install.sh --tier core     # preview the 5-skill minimum set
bash install.sh --tier core --apply
bash install.sh --id pbakaus/impeccable@impeccable --apply
bash install.sh --verify        # check which planned skills are already present
bash install.sh --apply --yes   # non-interactive apply
```

## Tiers

| Tier | Count | Meaning |
|---|---|---|
| `core` | 5 | Minimum set that runs the six-phase flow |
| `recommended` | 9 | Craft, reference and refactor lanes |
| `optional` | 6 | Specialist, low-signal, or review-before-install |

## Safety

- Default mode is **dry-run**. Only `--apply` installs, and only with an explicit `YES` confirmation (or `--yes` for automation).
- Installs are **global** (`-g`) and skip prompts (`-y`), per the documented CLI flags in the manifest.
- `--apply` writes `installer/results/install-<timestamp>.tsv` and `.log`; it never overwrites an earlier run.
- No command in the manifest was executed during research. Installation is your explicit action.
- Review `optional` entries before installing: `shadcn-ui/ui@shadcn` contains shell directives with no captured license; `leonxlnx/taste-skill@high-end-visual-design` is catalog-stale (repo moved); `sleek-design-mobile-apps` has 13 installs.

## Known caveats

- skills.sh install counts disagree across detail pages, leaderboard and repo aggregates; the manifest uses detail-page figures.
- The skills.sh API needs Vercel OIDC, so counts are read from rendered pages and cannot be cross-checked programmatically.
- `emilkowalski/skill@emil-design-eng` has a singular skills.sh URL slug, but the observed install command and repo use `emilkowalski/skills` (plural). The manifest uses the observed command form.
- `--verify` is a heuristic grep over `npx skills list` output, not a registry query.

## Editing the manifest

Add or remove objects in `skills[]`. Required fields: `id`, `tier`, `purpose`. Optional fields: `installs`, `source_url`, `first_seen`, `license`, `note`. Allowed tiers: `core`, `recommended`, `optional`. The installer derives the install command from `id`, so no command string needs editing.
