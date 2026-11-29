# Installation

## One-line install

```bash
npx skills add x-legion/god-tier-website --skill god-tier-website -g -y
```

Explicit URL form, equivalent:

```bash
npx skills add https://github.com/x-legion/god-tier-website --skill god-tier-website -g -y
```

Flags:

- `-g` installs globally for the current user. Drop it for project-local install.
- `-y` skips confirmation prompts.
- `--copy` copies files instead of symlinking them into agent directories.
- `-a <agents>` targets specific agents, for example `-a claude-code cursor`. Use `-a '*'` for all detected agents.

List what the repository ships before installing:

```bash
npx skills add x-legion/god-tier-website --list
```

Project-local install with real files:

```bash
npx skills add x-legion/god-tier-website --skill god-tier-website -y --copy
```

Verify what is installed:

```bash
npx skills list -g
```

## Use it without installing

```bash
npx skills use x-legion/god-tier-website@god-tier-website
```

This prints the usage prompt without writing a skill into an agent directory.

## Manual install from a release

Download `god-tier-website-v4.1.1.tar.gz` from the [v4.1.1 release](https://github.com/x-legion/god-tier-website/releases/tag/v4.1.1), verify it with `sha256sum -c checksums.sha256`, then copy `SKILL.md`, `references/`, `scripts/` and `templates/` into your agent's skills directory.

For this Hermes profile:

```bash
DEST="$HOME/.hermes/profiles/omh-tui/skills/creative/god-tier-website"
mkdir -p "$DEST"
cp -R SKILL.md references scripts templates LICENSE README.md docs "$DEST/"
```

## What the installer copies

The skills CLI clones this repository and installs the `god-tier-website` skill with its `SKILL.md`, `references/`, `scripts/` and `templates/`. `research/` is included in the clone but is not needed at runtime. `dist/` and `installer/results/` are generated and excluded from the repository.
