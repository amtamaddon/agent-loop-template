#!/usr/bin/env bash
# Shared claims log so two workers never take the same unit. Append-only: state/claims.log
#   bash scripts/claim.sh <who> <id>                    claim; exits 1 and prints TAKEN if someone else holds it
#   bash scripts/claim.sh <who> <id> <status> [why...]  record dropped / delivered / failed
# A unit is free again once its latest line is "dropped".
who="$1"; id="$2"; shift 2 || { echo "usage: claim.sh <who> <id> [status reason...]"; exit 2; }
F=state/claims.log; mkdir -p state; touch "$F"
if [ $# -eq 0 ]; then
  last="$(grep -F " $id " "$F" | tail -1)"
  case "$last" in
    "") ;;
    *" dropped"*) ;;
    *" $who $id "*) echo "already yours: $last"; exit 0 ;;
    *) echo "TAKEN: $last"; exit 1 ;;
  esac
  echo "$(date -u +%FT%TZ) $who $id claimed" >> "$F"; echo "claimed $id for $who"
else
  echo "$(date -u +%FT%TZ) $who $id $*" >> "$F"; echo "recorded $id $1"
fi
