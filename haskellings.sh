#!/usr/bin/env sh
set -eu
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$SCRIPT_DIR"
if ! command -v cabal >/dev/null 2>&1; then
  echo "cabal not found. Install cabal-install first."
  exit 1
fi
exec cabal --verbose=0 run haskellings -- "$@"
