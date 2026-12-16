#!/usr/bin/env bash
# Gate + checklist so improvements are shippable to open builds (SPEC-M23).
# Does not force-push, does not write USB disks, does not upload ISO blobs.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

CHANNEL_REMOTE="${VK_OS_CHANNEL_REMOTE:-origin}"
CHANNEL_BRANCH="${VK_OS_CHANNEL_BRANCH:-main}"

fail() { echo "FAIL: $*" >&2; exit 1; }
info() { echo "→ $*"; }

command -v git >/dev/null || fail "git required"

branch="$(git rev-parse --abbrev-ref HEAD)"
[[ "$branch" == "$CHANNEL_BRANCH" ]] || fail "check out $CHANNEL_BRANCH (on $branch)"

if [[ -n "$(git status --porcelain)" ]]; then
  fail "working tree dirty — commit improvements before shipping open builds"
fi

git fetch "$CHANNEL_REMOTE" "$CHANNEL_BRANCH" 2>/dev/null || true
local_r="$(git rev-parse HEAD)"
remote_r="$(git rev-parse "$CHANNEL_REMOTE/$CHANNEL_BRANCH" 2>/dev/null || echo missing)"
if [[ "$remote_r" == "missing" ]]; then
  fail "no $CHANNEL_REMOTE/$CHANNEL_BRANCH — push main to publish the open-build channel"
fi
if [[ "$local_r" != "$remote_r" ]]; then
  fail "local $CHANNEL_BRANCH ($local_r) != $CHANNEL_REMOTE/$CHANNEL_BRANCH ($remote_r) — push (or pull) first"
fi

info "Open-build channel OK: $CHANNEL_REMOTE/$CHANNEL_BRANCH @ $(git rev-parse --short HEAD)"
info "Installed systems: sudo nixos-rebuild switch --flake github:mads5/vk-family-os#<attr>"
info "OrbStack guest:    ./scripts/orb-vk-install.sh"
info "ISO refresh:       ./scripts/build-iso.sh && ./scripts/release-manifest.sh"

if [[ "${VK_OS_SHIP_MANIFEST:-0}" == "1" ]]; then
  info "Refreshing releases/MANIFEST.md from on-disk ISOs..."
  "$ROOT/scripts/release-manifest.sh"
fi

echo "SHIP_OK $(git rev-parse --short HEAD)"
