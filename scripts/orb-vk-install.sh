#!/usr/bin/env bash
# Apply VK Family OS guest overlay onto OrbStack machine `vk`.
set -euo pipefail

MACHINE="${ORB_MACHINE:-vk}"
REPO="${REPO:-/Users/veerkalantri/src/sovereign-home}"
GUEST_IMPORT="${REPO}/machines/orb-vk/guest.nix"

if ! command -v orb >/dev/null; then
  echo "FAIL: orb CLI not found (install OrbStack)" >&2
  exit 1
fi

if ! orb list 2>/dev/null | awk '{print $1}' | grep -qx "$MACHINE"; then
  echo "Creating OrbStack NixOS machine: $MACHINE"
  orb create --memory 8G --cpus 4 --disk 80G nixos:unstable "$MACHINE"
fi

orb -m "$MACHINE" test -f "$GUEST_IMPORT"
orb -m "$MACHINE" test -f /etc/nixos/configuration.nix

# Ensure configuration.nix imports the guest overlay (idempotent).
orb -m "$MACHINE" sudo bash -s <<EOS
set -euo pipefail
CFG=/etc/nixos/configuration.nix
MARKER="orb-vk/guest.nix"
if grep -q "\$MARKER" "\$CFG"; then
  echo "guest import already present"
else
  cp -a "\$CFG" "\$CFG.bak.\$(date +%Y%m%d%H%M%S)"
  # Insert after ./orbstack.nix in the imports list.
  awk -v guest="$GUEST_IMPORT" '
    /\\.\\/orbstack\\.nix/ && !done {
      print
      print "      " guest
      done=1
      next
    }
    { print }
    END { if (!done) exit 1 }
  ' "\$CFG" > "\$CFG.new"
  mv "\$CFG.new" "\$CFG"
  echo "added guest import"
fi
grep -n "orb-vk\\|orbstack.nix\\|lxc-container" "\$CFG" | head -20
EOS

echo "=== nixos-rebuild switch (this downloads packages; may take a while) ==="
orb -m "$MACHINE" sudo nixos-rebuild switch --impure 2>&1

echo "=== installed markers ==="
orb -m "$MACHINE" test -f /etc/sovereign-home/ORBSTACK.txt && orb -m "$MACHINE" cat /etc/sovereign-home/ORBSTACK.txt
orb -m "$MACHINE" bash -lc 'command -v firefox; command -v codium; command -v soffice; command -v thunderbird; command -v vlc; command -v stellarium; command -v flatpak'

echo "OK: open OrbStack → machine '$MACHINE', or: orb -m $MACHINE firefox"
