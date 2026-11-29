# god-tier-website

A portable, deployment-ready package for the canonical `god-tier-website` v4.0 skill: a compact TOON injection surface, a blocking UI/UX and motion taste bar, and the full C1–C117 capability archive.

**Live showcase:** https://x-legion.github.io/god-tier-website/ — built with the skill itself. Source: [`site/`](site/).

## Install in one line

```bash
npx skills add x-legion/god-tier-website --skill god-tier-website -g -y
```

Drop `-g` for project-local install, add `--copy` for real files instead of symlinks, or use the full URL form:

```bash
npx skills add https://github.com/x-legion/god-tier-website --skill god-tier-website -g -y
```

See [docs/installation.md](docs/installation.md) for the no-install prompt, agent targeting and manual install.

## Deploy

```bash
bash check.sh          # validate manifest, hashes, gates and installer dry-run
bash package.sh        # build dist/god-tier-website-v4.1.1.tar.gz and .zip
```

See `DEPLOYMENT.md` for the target-directory install step and what is excluded from the package.

## Use the skill

The live skill is installed at `~/.hermes/profiles/omh-tui/skills/creative/god-tier-website/SKILL.md` and loads as `god-tier-website`. Ask for an award-tier website build and the skill supplies the six-phase flow:

`DISCOVER → DECIDE → DESIGN → BUILD → GATE → SHIP`

By default the LLM sees only `SKILL.md` (7,903 B). The 117-rule catalog is loaded on demand from `references/capabilities.toon`, with a JSON twin for tooling. The pre-rewrite v3.2 text is archived at `references/SKILL.v3.2.full.md`.

A separate compact mirror is installed as `god-tier-website-core` for contexts that need only the always-on gates and taste rules.

## What is inside

- `SKILL.md` — v4.0 compact TOON core, 10 gates, 12 UI/UX taste rules, 12 motion taste rules.
- `references/capabilities.toon` / `.json` — all 117 C rules, deduplicated and byte-identical to v3.2.
- `references/visual-gate.md`, `provenance.md`, `conflict.md`, `reference-anchor.md` — gate artifacts.
- `scripts/payload-check.sh`, `templates/` — payload and comparison helpers.
- `installer/` — optional, network-dependent skills.sh installer for referenced packages; dry-run by default.
- `DEPLOY-MANIFEST.json` — exact deployment file list with SHA-256 hashes.
- `check.sh`, `package.sh` — verification and reproducible packaging.
- `REWRITE-V4.md` — measured v3.2 → v4.0 delta and verification notes.
- `docs/` — installation, copyable prompt examples and the Q1–Q10 evidence contract.

## Examples

See [docs/examples.md](docs/examples.md) for copyable prompts covering landing pages, dashboards, editorial portfolios, motion fallbacks and design review.

## Gate bar

Q1–Q10 are binding. Q3 needs a visual verdict ≥90/100 with zero FAIL axes and a repair/recapture log; Q6 uses published CSSDA/Awwwards weights with per-axis rendered evidence; Q10 requires a named reference baseline and a taste delta on hierarchy, type, spacing and signature. `UNVERIFIED` is terminal: no later phase, comparison wrap-up or verifier may relabel it PASS.

## Audit trail

`research/` holds the source research, drafts and verification logs. It is deliberately excluded from deployment packages. `REWRITE-V4.md` records the rewrite's measured deltas, verified items and limitations.

## License

MIT. See `LICENSE`.
