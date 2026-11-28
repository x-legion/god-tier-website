#!/usr/bin/env bash
# Install (or dry-run / verify) the skill.sh skills required by god-tier-website.
# Default is dry-run. Nothing is installed without --apply.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MANIFEST="$HERE/skills.manifest.json"
MODE="dry-run"
TIER="all"
ONLY_ID=""
YES=0

usage() {
  cat <<'USAGE'
Usage: bash install-skills.sh [options]

Options:
  --dry-run          Print the plan only (default)
  --apply            Actually run `npx skills add <id> -g -y`
  --verify           Check which planned skills are already present
  --tier TIER        core | recommended | optional | all (default: all)
  --id ID            Act on one exact package id
  --yes              Skip the apply confirmation prompt (for automation)
  -h, --help         Show this help

Safety: default is dry-run. --apply is the only mode that changes anything.
All install commands are documented in skills.manifest.json and are global (-g).
USAGE
}

while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) MODE="dry-run" ;;
    --apply) MODE="apply" ;;
    --verify) MODE="verify" ;;
    --tier) TIER="${2:?--tier needs a value}"; shift ;;
    --id) ONLY_ID="${2:?--id needs a value}"; shift ;;
    --yes) YES=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

case "$TIER" in
  core|recommended|optional|all) ;;
  *) echo "Invalid --tier: $TIER (use core|recommended|optional|all)" >&2; exit 2 ;;
esac

[ -f "$MANIFEST" ] || { echo "Missing manifest: $MANIFEST" >&2; exit 2; }
command -v python3 >/dev/null || { echo "python3 is required" >&2; exit 2; }

plan_lines() {
  python3 - "$MANIFEST" "$TIER" "$ONLY_ID" <<'PY'
import json, sys
manifest, tier, only = sys.argv[1], sys.argv[2], sys.argv[3]
with open(manifest, encoding="utf-8") as fh:
    data = json.load(fh)
for skill in data["skills"]:
    if only and skill["id"] != only:
        continue
    if tier != "all" and skill["tier"] != tier:
        continue
    print("\t".join([
        skill["id"],
        skill["tier"],
        "npx skills add %s -g -y" % skill["id"],
        skill.get("note", "").replace("\t", " ").replace("\n", " "),
    ]))
PY
}

PLAN="$(plan_lines)"
if [ -z "$PLAN" ]; then
  echo "No skills matched --tier=$TIER --id=${ONLY_ID:-<any>}"
  exit 0
fi

COUNT="$(printf '%s\n' "$PLAN" | wc -l | tr -d ' ')"
echo "god-tier-website skill installer"
echo "mode=$MODE  tier=$TIER  count=$COUNT  source=skills.sh (retrieved 2026-11-27)"
echo

case "$MODE" in
  dry-run)
    printf '%-62s %-12s %s\n' "ID" "TIER" "NOTE"
    while IFS=$'\t' read -r id tier cmd note; do
      printf '%-62s %-12s %s\n' "$id" "$tier" "$note"
      printf '    %s\n' "$cmd"
    done <<< "$PLAN"
    echo
    echo "Dry run only. Re-run with --apply to install."
    ;;

  apply)
    command -v npx >/dev/null || { echo "npx is required for --apply" >&2; exit 2; }
    echo "This installs $COUNT skill(s) GLOBALLY with -g -y."
    if [ "$YES" -ne 1 ]; then
      printf 'Type YES to continue: '
      read -r answer
      [ "$answer" = "YES" ] || { echo "Aborted."; exit 1; }
    fi
    TS="$(date +%Y%m%dT%H%M%S)"
    OUT="$HERE/results"
    mkdir -p "$OUT"
    RESULTS="$OUT/install-$TS.tsv"
    LOG="$OUT/install-$TS.log"
    printf 'timestamp\tid\tstatus\tnote\n' > "$RESULTS"
    : > "$LOG"
    ok=0; fail=0
    while IFS=$'\t' read -r id tier cmd note; do
      printf '[%d/%d] %s (%s)\n' "$((ok+fail+1))" "$COUNT" "$id" "$tier"
      if npx skills add "$id" -g -y >>"$LOG" 2>&1; then
        status="ok"; ok=$((ok+1))
      else
        status="fail"; fail=$((fail+1))
      fi
      printf '%s\t%s\t%s\t%s\n' "$(date -u +%FT%TZ)" "$id" "$status" "$note" >> "$RESULTS"
    done <<< "$PLAN"
    echo
    echo "Applied: $ok ok, $fail failed"
    echo "Results: $RESULTS"
    echo "Log:     $LOG"
    [ "$fail" -eq 0 ]
    ;;

  verify)
    command -v npx >/dev/null || { echo "npx is required for --verify" >&2; exit 2; }
    echo "Fetching installed skill list with: npx skills list"
    LIST="$(npx skills list 2>&1 || true)"
    present=0; missing=0
    printf '%-62s %s\n' "ID" "STATUS (heuristic)"
    while IFS=$'\t' read -r id tier cmd note; do
      short="${id##*@}"
      if grep -Fqi -- "$short" <<< "$LIST"; then
        echo "$(printf '%-62s PRESENT' "$id")"
        present=$((present+1))
      else
        echo "$(printf '%-62s NOT-FOUND' "$id")"
        missing=$((missing+1))
      fi
    done <<< "$PLAN"
    echo
    echo "Heuristic match on 'npx skills list' output: $present present, $missing not found."
    echo "If npx skills list is unavailable, check the skill directories directly."
    ;;
esac
