#!/usr/bin/env bash
# Baseline replication = POPE via lmms-eval (see docs/POPE_REPLICATION.md).

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
exec bash "$SCRIPT_DIR/eval_pope.sh"
