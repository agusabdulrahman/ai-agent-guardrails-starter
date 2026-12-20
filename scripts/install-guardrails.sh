#!/usr/bin/env bash
# Copy the guardrail templates for one stack into a target project, byte for byte.
#
# Usage: scripts/install-guardrails.sh <python-fastapi|nextjs-ts|vite-ts|node-ts|flutter-dart> [target-dir] [--dry-run]
#
# - Files are copied exactly as they are in this repo: nothing is generated or rewritten.
# - A file that already exists in the target is NEVER overwritten. It is reported as
#   CONFLICT, with the template's path, so it can be merged by hand (or by the agent skill).
# - `package.json.snippet` is never copied: its scripts must be merged into package.json.
set -euo pipefail

usage() {
  echo "Usage: $0 <python-fastapi|nextjs-ts|vite-ts|node-ts|flutter-dart> [target-dir] [--dry-run]" >&2
  exit 2
}

stack="" target="." dry_run=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry_run=1 ;;
    -h|--help) usage ;;
    *) if [ -z "$stack" ]; then stack="$arg"; else target="$arg"; fi ;;
  esac
done

case "$stack" in
  python-fastapi|nextjs-ts|vite-ts|node-ts|flutter-dart) ;;
  *) usage ;;
esac

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -d "$target" ] || { echo "Target directory not found: $target" >&2; exit 2; }
target="$(cd "$target" && pwd)"
[ "$root" != "$target" ] || { echo "Target must be another project, not this starter repo." >&2; exit 2; }

copied=() conflicts=() manual=()

# copy <source relative to starter root> <destination relative to target>
copy() {
  local src="$root/$1" dest="$target/$2"
  if [ -e "$dest" ]; then
    if cmp -s "$src" "$dest"; then return; fi # already identical: nothing to do
    conflicts+=("$2  (template: $src)")
    return
  fi
  if [ "$dry_run" -eq 0 ]; then
    mkdir -p "$(dirname "$dest")"
    cp -p "$src" "$dest"
  fi
  copied+=("$2")
}

# 1. Everything in the stack folder (including the hidden .github/), except the snippet.
while IFS= read -r -d '' file; do
  rel="${file#"$root/$stack/"}"
  if [ "$rel" = "package.json.snippet" ]; then
    manual+=("Merge the \"scripts\" from $file into package.json")
    continue
  fi
  copy "$stack/$rel" "$rel"
done < <(find "$root/$stack" -type f -print0 | sort -z)

# 2. Shared files.
copy "scripts/check-suppressions.sh" "scripts/check-suppressions.sh"
copy "templates/AGENTS.md" "AGENTS.md"
copy "templates/FEATURE_MAP.md" "FEATURE_MAP.md"
copy "templates/PR_CHECKLIST.md" ".github/pull_request_template.md"

# 3. Values that must be set per project (the only edits allowed to the copies).
case "$stack" in
  python-fastapi) manual+=("Set root_package in .importlinter if your package is not 'app'") ;;
  vite-ts) manual+=("Add vitest.config.ts to the \"include\" list in tsconfig.node.json") ;;
esac
manual+=("Replace @repo-owner in .github/CODEOWNERS with your GitHub username or team")
manual+=("Fill in FEATURE_MAP.md with this project's features")

[ "$dry_run" -eq 1 ] && echo "(dry run: nothing was written)"
echo "Stack:  $stack"
echo "Target: $target"
echo
echo "Copied (${#copied[@]}):"
for f in ${copied[@]+"${copied[@]}"}; do echo "  + $f"; done
if [ "${#conflicts[@]}" -gt 0 ]; then
  echo
  echo "CONFLICT, already exists and was not touched (${#conflicts[@]}):"
  for f in ${conflicts[@]+"${conflicts[@]}"}; do echo "  ! $f"; done
fi
echo
echo "To do by hand:"
for m in "${manual[@]}"; do echo "  - $m"; done
