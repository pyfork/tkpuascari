#!/usr/bin/env bash
# Builder-Sonnet5.5-agent
# Prints "<id> complete: promote it (an app story only once it is also live)" for every `State: ready` story whose
# slices are all on main. Run at session start, and by block-merge.sh before
# `gh pr create`. Silent when nothing is owed.
# Reads local refs only, never the network, so the hook's time limit can't
# matter; the cost is that origin/main is as fresh as the last fetch.
# shortcut: "slice on main" is a `Position: Slice N of <feature>` line in a
# commit message on main, not a read of the review result; merging needs a
# green slice-review (guard 1), so the checks passed unless the owner
# bypassed. Upgrade to the review result if bypass merges become routine.
set -uo pipefail
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
stories="${STORIES_DIR:-docs/owner/stories}"
ref="${MAIN_REF:-origin/main}"
git rev-parse -q --verify "$ref" > /dev/null 2>&1 || exit 0
log="$(git log "$ref" --format=%B 2> /dev/null)"

# one line per citation: "<feature> <N> <id>", from each plan's `Story:` lines
cites="$(git ls-tree -r --name-only "$ref" plans/ 2> /dev/null | grep -E '^plans/.+-plan\.md$' | while IFS= read -r p; do
  f="${p#plans/}"; f="${f%-plan.md}"
  git show "$ref:$p" | awk -v f="$f" '
    /^## Slice [0-9]+/ { n = $3; sub(/[^0-9].*/, "", n) }
    /^(- \*\*)?Story:/ && n != "" { s = $0; sub(/^[^:]*:/, "", s)
      k = split(s, a, /[^A-Za-z0-9]+/); for (i = 1; i <= k; i++) if (a[i] ~ /^[a-z][0-9][0-9]$/) print f, n, a[i] }'
done)"

for file in "$stories"/*.md; do
  [ -f "$file" ] || continue
  head -n 1 "$file" | grep -q '^State: ready' || continue
  # <id>-<slug>.md, or <group>-<id>-<slug>.md
  id="$(basename "$file" | sed -nE 's/^([0-9]+-)?([a-z][0-9]{2})[-.].*/\2/p')"
  [ -n "$id" ] || continue
  rows="$(awk -v id="$id" '$3 == id' <<< "$cites")"
  [ -n "$rows" ] || continue
  built=1
  while read -r f n _; do
    grep -Eq "^Position:[[:space:]]+Slice $n of $f([^[:alnum:]_-]|\$)" <<< "$log" || { built=0; break; }
  done <<< "$rows"
  [ "$built" = 1 ] && echo "$id complete: promote it (an app story only once it is also live)"
done
exit 0
