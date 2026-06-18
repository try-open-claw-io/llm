#!/usr/bin/env bash
# Sync the canonical `toc-guidelines` skill into this repo.
#
# The source of truth lives in the openclaw-plane workspace. Edit it THERE,
# then run this script to copy the latest version into llm/skills/toc-guidelines
# so it can be committed and pushed to the `llm` repo.
#
# Usage:  bash sync-toc-guidelines.sh
set -euo pipefail

SRC="/Users/hoangtuan.it93/firegroup/openclaw-plane/openclaw-main/skills/toc-guidelines"
# Resolve repo root from this script's location so it works from any cwd.
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DST="$REPO_ROOT/skills/toc-guidelines"

if [[ ! -d "$SRC" ]]; then
  echo "ERROR: source not found: $SRC" >&2
  exit 1
fi

echo "Syncing toc-guidelines:"
echo "  from: $SRC"
echo "  to:   $DST"

# --delete keeps the copy an exact mirror (removes files deleted at source).
rsync -a --delete "$SRC/" "$DST/"

echo "Done. Review changes with:  git -C \"$REPO_ROOT\" status skills/toc-guidelines"
