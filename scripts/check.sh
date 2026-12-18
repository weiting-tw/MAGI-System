#!/usr/bin/env bash
# Non-interactive gate: .claude-plugin/marketplace.json is valid and every skill it lists
# exists with a name and description in its SKILL.md frontmatter.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

command -v jq >/dev/null || { echo "missing prerequisite: jq" >&2; exit 1; }
jq empty .claude-plugin/marketplace.json

fail=0
while IFS= read -r p; do
  f="$p/SKILL.md"
  if [ ! -f "$f" ]; then echo "missing: $f" >&2; fail=1; continue; fi
  head -n 1 "$f" | grep -qx -- '---' || { echo "no frontmatter: $f" >&2; fail=1; }
  for k in name description; do
    sed -n '2,/^---$/p' "$f" | grep -q "^$k:" || { echo "no $k in frontmatter: $f" >&2; fail=1; }
  done
done < <(jq -r '.plugins[].skills[]' .claude-plugin/marketplace.json)

[ "$fail" -eq 0 ] && echo "ok: .claude-plugin/marketplace.json and $(jq '[.plugins[].skills[]]|length' .claude-plugin/marketplace.json) skill paths"
exit "$fail"
