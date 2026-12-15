#!/usr/bin/env bash
# Install Nix on the Linux builder (OrbStack Fedora). Controlled side effect.
set -euo pipefail
if command -v nix >/dev/null 2>&1; then
  echo "Nix already installed: $(nix --version)"
  exit 0
fi
echo "Installing Nix (Determinate Systems installer, no daemon modifications beyond Nix)..."
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install --no-confirm
# shellcheck disable=SC1091
if [[ -f /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]]; then
  # shellcheck source=/dev/null
  . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
fi
nix --version
