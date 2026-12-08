#!/usr/bin/env bash
# Copies each shared checklist in pickle's root references/ into every skill that links it as
# `references/shared/<file>.md` (from SKILL.md) or `../references/shared/<file>.md` (from the
# skill's own references/). A per-skill `npx skills add` copies only skills/<name>/, so the copy is
# what ships there; the plugin install reads the same copy. Links inside fenced code do not count.
# Port of upstream's scripts/sync-shared-references.js, reading pickle's references/, which carries
# pickle's edits.
#
# skills/<name>/references/shared/ belongs to this script: a run rewrites it, and --check exits 1
# if it differs from what a run would write.
#
# Usage: bash scripts/sync-shared-references.sh [--check]
set -euo pipefail
cd "$(dirname "$0")/.."

# Names a file links under a prefix (a regex), outside fenced code blocks.
linked() {
  P=$2 perl -ne '
    s/\r?\n\z//;
    if ($open) {
      $open = 0 if /^ {0,3}(`{3,}|~{3,})[ \t]*$/ && substr($1, 0, 1) eq $m && length($1) >= $n;
      next;
    }
    if (/^ {0,3}(`{3,}|~{3,})(.*)$/ && !(substr($1, 0, 1) eq "`" && index($2, "`") >= 0)) {
      ($open, $m, $n) = (1, substr($1, 0, 1), length $1);
      next;
    }
    print "$1\n" while /(?<![A-Za-z0-9._\/-])$ENV{P}([A-Za-z0-9._-]+\.md)/g;
  ' "$1"
}

# Every copy the skills need, one skills/<name>/references/shared/<file> per line.
expected() {
  for d in skills/*/; do
    d=${d%/}
    [ -f "$d/SKILL.md" ] || continue
    {
      linked "$d/SKILL.md" 'references\/shared\/'
      for f in "$d"/references/*.md; do
        if [ -f "$f" ]; then linked "$f" '\.\.\/references\/shared\/'; fi
      done
    } | sort -u | while read -r n; do
      if [ -f "references/$n" ]; then echo "$d/references/shared/$n"; fi
    done
  done
}

copies=$(expected)
count=$(printf '%s' "$copies" | grep -c . || true)

if [ "${1:-}" = "--check" ]; then
  problems=0
  for c in $copies; do
    if [ ! -f "$c" ]; then echo "  ✗  missing  $c"; problems=$((problems + 1))
    elif ! cmp -s "references/${c##*/}" "$c"; then echo "  ✗  stale    $c"; problems=$((problems + 1))
    fi
  done
  for c in skills/*/references/shared/*; do
    [ -e "$c" ] || continue
    echo "$copies" | grep -qxF "$c" || { echo "  ✗  unused   $c"; problems=$((problems + 1)); }
  done
  if [ "$problems" -gt 0 ]; then
    echo
    echo "$problems shared-reference copies out of date. Run: bash scripts/sync-shared-references.sh"
    exit 1
  fi
  echo "$count shared-reference copies match."
  exit 0
fi

for d in skills/*/; do
  rm -rf "${d}references/shared"
  rmdir "${d}references" 2>/dev/null || true
done
for c in $copies; do
  mkdir -p "$(dirname "$c")"
  cp "references/${c##*/}" "$c"
done
echo "$count shared-reference copies written."
