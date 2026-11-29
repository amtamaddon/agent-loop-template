#!/usr/bin/env bash
# PROJECT-SPECIFIC checker. Exit 0 only if the result for unit $1 is correct.
# Must not rely on the worker's own judgment. On success, record the pass so deliver.sh can verify it:
#   mkdir -p state/checked && date -u +%FT%TZ > "state/checked/$1"
echo "check.sh is not written yet: fill it in for this project (see PROJECT.md)" >&2
exit 1
