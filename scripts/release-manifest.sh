#!/usr/bin/env bash
# Refresh SHA-256 sidecars and releases/MANIFEST.md from on-disk ISOs (do not git-add ISOs).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REL="$ROOT/releases"
REV="$(git -C "$ROOT" rev-parse --short HEAD 2>/dev/null || echo unknown)"
DATE="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

shopt -s nullglob
isos=("$REL"/*.iso)
if [[ ${#isos[@]} -eq 0 ]]; then
  echo "No ISOs in $REL" >&2
  exit 1
fi

{
  echo "# Release artifacts"
  echo
  echo "Generated: $DATE"
  echo "Git revision: \`$REV\`"
  echo
  echo "ISO binaries live under \`releases/\` locally and are **not** committed to git."
  echo "Verify downloads with the \`.sha256\` sidecars."
  echo
} >"$REL/MANIFEST.md"

for iso in "${isos[@]}"; do
  base="$(basename "$iso")"
  echo "hashing $base ..."
  sum="$(shasum -a 256 "$iso" | awk '{print $1}')"
  echo "$sum  $base" | tee "$iso.sha256"
  size="$(wc -c <"$iso" | tr -d ' ')"
  {
    echo "## $base"
    echo
    echo "| Field | Value |"
    echo "|-------|-------|"
    echo "| SHA256 | \`$sum\` |"
    echo "| Size (bytes) | $size |"
    echo "| Recorded | $DATE |"
    echo "| Git | \`$REV\` |"
    echo
  } >>"$REL/MANIFEST.md"
done

echo "Wrote $REL/MANIFEST.md"
