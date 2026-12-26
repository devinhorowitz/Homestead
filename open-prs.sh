#!/usr/bin/env bash
# Opens one PR per fix on DamageZedd's repository. Without --go it only lists them.
# usage: bash open-prs.sh [--go] [branch ...]
set -euo pipefail
cd "$(dirname "$0")"
REPO=DamageZedd/Homestead-Stalker-Settlement-Builder
FORK=devinhorowitz
GO=0
if [ "${1:-}" = "--go" ]; then GO=1; shift; fi
WANT=" $* "

while IFS=$'\t' read -r branch title <&3; do
  if [ $# -gt 0 ] && [[ "$WANT" != *" $branch "* ]]; then continue; fi
  if [ $GO -eq 0 ]; then echo "would open: $branch: $title"; continue; fi
  url=$(gh pr list -R "$REPO" --state all --author "$FORK" --head "$branch" --json url --jq '.[0].url // empty')
  if [ -n "$url" ]; then echo "already there: $url"; continue; fi
  gh pr create -R "$REPO" --base main --head "$FORK:$branch" --title "$title" --body-file "prs/$branch.md"
  sleep 3
done 3< prs/list.tsv
