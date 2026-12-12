#!/usr/bin/env bash
# A doc for people stays short and its agent version stays complete, but both cover the same topics.
# Every ## and ### heading of the people version must appear, in the same order, in the agent version,
# which may add sections of its own. The two versions must not link to each other.
#
# Usage:
#   docs-in-sync.sh PEOPLE_DOC AGENT_DOC [PEOPLE_DOC AGENT_DOC ...]
#   docs-in-sync.sh            # checks docs/*.md and plans/*.md against docs/agents/ and plans/agents/
set -eu
shopt -s nullglob

# Headings inside fenced code blocks don't count. A missing file makes awk fail,
# and a people version without headings fails too.
check_headings() {
  awk '
    FNR == 1 { fenced = 0 }
    /^```/ { fenced = !fenced; next }
    fenced || !/^###? / { next }
    FILENAME == ARGV[1] { want[++n] = $0; next }
    i < n && $0 == want[i + 1] { i++ }
    END {
      if (n == 0) { print ARGV[1] " has no headings to check"; exit 1 }
      if (i == n) exit 0
      print ARGV[2] " is missing these headings from " ARGV[1] ", or has them out of order:"
      for (j = i + 1; j <= n; j++) print "  " want[j]
      exit 1
    }
  ' "$1" "$2"
}

# Each version is read on its own, so a link to the other one leaks or confuses.
check_no_links() {
  local name status=0
  name=$(basename "$1")
  if grep -n "agents/$name" "$1"; then
    echo "$1 links to its agent version"; status=1
  fi
  if grep -n "](\.\./$name\|](\.\./\.\./[^)]*/$name" "$2"; then
    echo "$2 links to its people version"; status=1
  fi
  return "$status"
}

pairs=()
if [ "$#" -eq 0 ]; then
  for doc in docs/*.md plans/*.md; do
    pairs+=("$doc" "$(dirname "$doc")/agents/$(basename "$doc")")
  done
  [ "${#pairs[@]}" -gt 0 ] || { echo "no docs/*.md or plans/*.md here"; exit 1; }
elif [ $(( $# % 2 )) -ne 0 ]; then
  echo "usage: $0 [PEOPLE_DOC AGENT_DOC ...]"; exit 2
else
  pairs=("$@")
fi

status=0
for (( k = 0; k < ${#pairs[@]}; k += 2 )); do
  for f in "${pairs[k]}" "${pairs[k + 1]}"; do
    [ -f "$f" ] || echo "missing: $f"
  done
  [ -f "${pairs[k]}" ] && [ -f "${pairs[k + 1]}" ] || { status=1; continue; }
  check_headings "${pairs[k]}" "${pairs[k + 1]}" || status=1
  check_no_links "${pairs[k]}" "${pairs[k + 1]}" || status=1
done
[ "$status" -eq 0 ] && echo "in sync: $(( ${#pairs[@]} / 2 )) pair(s)"
exit "$status"
