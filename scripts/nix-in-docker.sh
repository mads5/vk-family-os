#!/usr/bin/env bash
# Run Nix against this repo inside a disposable nixos/nix container (OrbStack/Docker).
# Safer than curl|sh host installs. Does not mount host secrets directories.
# Uses persistent volume `sovereign-nix` for the Nix store across runs.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
docker volume inspect sovereign-nix >/dev/null 2>&1 || docker volume create sovereign-nix >/dev/null
exec docker run --rm \
  -v "${ROOT}:/work" \
  -v sovereign-nix:/nix \
  -w /work \
  nixos/nix \
  nix --extra-experimental-features 'nix-command flakes' \
  --option sandbox false \
  "$@"
