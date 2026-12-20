#!/usr/bin/env bash
# Tolak komentar yang membungkam linter/type-checker pada kode BARU.
# Kode lama tidak ikut dicek, jadi aman dipasang di repo existing.
#
# Basis pembanding: $GUARDRAIL_BASE, atau merge-base dengan origin/main / origin/master / main / master.
set -euo pipefail

PATTERN='#[[:space:]]*noqa|#[[:space:]]*type:[[:space:]]*ignore|#[[:space:]]*pyright:[[:space:]]*ignore|eslint-disable|@ts-ignore|@ts-nocheck|//[[:space:]]*ignore(_for_file)?:'
EXCLUDES=(':(exclude)*.md' ':(exclude)**/check-suppressions.sh')

base="${GUARDRAIL_BASE:-}"
if [ -z "$base" ]; then
  for ref in origin/main origin/master main master; do
    if git rev-parse --verify -q "$ref" >/dev/null; then
      base="$(git merge-base HEAD "$ref")"
      break
    fi
  done
fi
base="${base:-HEAD}"

# Baris yang ditambahkan (commit + working tree) dibanding basis.
hits="$(git diff --unified=0 --no-color "$base" -- . "${EXCLUDES[@]}" | awk -v pat="$PATTERN" '
  /^\+\+\+ b\// { file = substr($0, 7); next }
  /^@@/ { split($3, a, ","); line = substr(a[1], 2) + 0; next }
  /^\+/ { if ($0 ~ pat) print file ":" line ": " substr($0, 2); line++ }
')"

# File baru yang belum di-track git.
while IFS= read -r -d '' f; do
  if found="$(grep -nE "$PATTERN" -- "$f")"; then
    hits+=$'\n'"$(printf '%s\n' "$found" | sed "s|^|$f:|")"
  fi
done < <(git ls-files -z --others --exclude-standard -- . "${EXCLUDES[@]}")

hits="$(printf '%s' "$hits" | sed '/^$/d')"
if [ -n "$hits" ]; then
  echo "✗ Ditemukan komentar suppression baru (dibanding ${base:0:12}):"
  echo "$hits"
  echo
  echo "Perbaiki akar masalahnya, jangan bungkam error. Jika memang tidak bisa dihindari,"
  echo "minta persetujuan reviewer manusia dan catat alasannya di deskripsi PR."
  exit 1
fi
echo "✓ Tidak ada komentar suppression baru."
