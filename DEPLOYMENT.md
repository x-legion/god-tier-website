# Deployment

The deployable artifact is the packaged skill, not the research archive. `research/` stays in the working tree as an audit trail and is excluded from `dist/`.

## Quick start

```bash
bash check.sh          # validates manifest, SKILL.md, gates and installer dry-run
bash package.sh        # builds dist/god-tier-website-v4.0.1.tar.gz and .zip
```

The package contains only the files listed in `DEPLOY-MANIFEST.json`, each with a recorded SHA-256. `check.sh` re-verifies those hashes. Current artifact: `god-tier-website-v4.0.1.tar.gz` / `.zip`.

## Install the skill

Fastest path — the skills CLI handles the clone and agent linking:

```bash
npx skills add x-legion/god-tier-website --skill god-tier-website -g -y
```

Drop `-g` for project-local, add `--copy` for real files, or pass `-a <agents>` to target specific agents. Full details: [docs/installation.md](docs/installation.md).

Manual copy:

```bash
DEST="$HOME/.hermes/profiles/omh-tui/skills/creative/god-tier-website"
mkdir -p "$DEST"
cp -R SKILL.md references scripts templates LICENSE README.md DEPLOYMENT.md "$DEST/"
```

`install.sh` is optional and network-dependent: it installs the referenced skills.sh packages with `npx skills add <id> -g -y`. It is dry-run by default and never installs without `--apply`. The canonical skill works without those optional packages; it only needs the files in this project.

## Gate contract at deploy time

- Default injection surface: `SKILL.md` (TOON core, v4.0).
- Deep capability lookup: `references/capabilities.toon` / `.json` (C1–C117).
- Blocking gates: Q1–Q10; Q3/Q6/Q10 require the visual loop artifact.
- `UNVERIFIED` is terminal and cannot be relabelled by a later phase or summary.

## Not in the deployment package

- `research/` — source research, drafts and verification logs.
- `installer/results/` — generated install logs.
- `dist/` — generated packages.

`references/SKILL.v3.2.full.md` is included because v4.0 points to it as the pre-rewrite archive.
