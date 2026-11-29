#!/usr/bin/env bash
# PROJECT-SPECIFIC: print candidate unit ids, one per line, to stdout.
# Examples:
#   ls incoming/*.csv | xargs -n1 basename                       # files dropped in a folder
#   aws s3 ls s3://bucket/raw/ | awk '{print $4}'                 # objects in a bucket
#   gh api repos/OWNER/REPO/issues --jq '.[].number'              # open tickets
echo "find_work.sh is not written yet: fill it in for this project (see PROJECT.md)" >&2
exit 1
