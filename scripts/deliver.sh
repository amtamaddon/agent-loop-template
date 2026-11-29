#!/usr/bin/env bash
# PROJECT-SPECIFIC: the single side effect that makes a result count.
# usage: bash scripts/deliver.sh <id> "<one-line summary>"
set -e
id="$1"; summary="$2"
[ -f "state/checked/$id" ] || { echo "refusing: $id has not passed scripts/check.sh"; exit 1; }
# --- do the delivery here (open a PR, promote staging to production, write to an outbox for the owner) ---
echo "deliver.sh is not written yet: fill it in for this project (see PROJECT.md)" >&2
exit 1
# --- then record it ---
# echo "$(date -u +%FT%TZ) $id delivered $summary" >> state/results.log
# bash scripts/claim.sh "${WORKER:-worker}" "$id" delivered
