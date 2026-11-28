#!/usr/bin/env bash
# Repository checks: frontmatter, required files, and relative Markdown links.
set -euo pipefail
cd "$(dirname "$0")/.."

fail=0
err() { echo "error: $*" >&2; fail=1; }

for f in SKILL.md README.md LICENSE NOTICE CHANGELOG.md AGENTS.md; do
  [ -f "$f" ] || err "missing $f"
done

# SKILL.md frontmatter: opening line, name, description, license, version.
[ "$(head -n 1 SKILL.md)" = "---" ] || err "SKILL.md must start with a frontmatter block"
front=$(awk 'NR==1{next} /^---$/{exit} {print}' SKILL.md)
grep -qx 'name: write-like-human' <<<"$front" || err "SKILL.md name must be write-like-human"
grep -q '^description:' <<<"$front" || err "SKILL.md has no description"
grep -qx 'license: GPL-3.0-or-later' <<<"$front" || err "SKILL.md license must be GPL-3.0-or-later"
version=$(sed -n 's/^  version: "\(.*\)"$/\1/p' <<<"$front")
[ -n "$version" ] || err "SKILL.md has no metadata.version"
grep -q "^## $version " CHANGELOG.md || err "CHANGELOG.md has no entry for $version"

# Relative links in Markdown files must point to existing files.
for md in *.md; do
  while IFS= read -r target; do
    path=${target%%#*}
    [ -z "$path" ] && continue
    [ -e "$path" ] || err "$md links to missing file: $target"
  done < <(grep -oE '\]\([^)]+\)' "$md" | sed -E 's/^\]\((.*)\)$/\1/' | grep -vE '^(https?:|mailto:|#)' || true)
done

# Paths in backticks that look like repo files must exist.
for md in AGENTS.md; do
  while IFS= read -r p; do
    [ -e "$p" ] || err "$md cites missing path: $p"
  done < <(grep -oE '`(scripts/[^`]+|[A-Z]+\.md|NOTICE|LICENSE)`' "$md" | tr -d '`' | sort -u)
done

[ "$fail" -eq 0 ] && echo "All checks passed."
exit "$fail"
