#!/usr/bin/env bash
# Project entry point. Default is a safe dry run.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec bash "$HERE/installer/install-skills.sh" "$@"
