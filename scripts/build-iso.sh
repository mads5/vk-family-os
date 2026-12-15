#!/usr/bin/env bash
# Build M1 ISO inside disposable nixos/nix + persistent store volume; copy to releases/.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
docker volume inspect sovereign-nix >/dev/null 2>&1 || docker volume create sovereign-nix >/dev/null
docker run --rm \
  -v "${ROOT}:/work" \
  -v sovereign-nix:/nix \
  -w /work \
  nixos/nix \
  sh -c '
    set -euo pipefail
    nix --extra-experimental-features "nix-command flakes" build .#vm-dev-iso \
      --option sandbox false -L --out-link /work/result-iso
    rm -f /work/releases/sovereign-home-m1-aarch64.iso
    cp -L /work/result-iso/iso/*.iso /work/releases/sovereign-home-m1-aarch64.iso
    chmod 644 /work/releases/sovereign-home-m1-aarch64.iso
    sha256sum /work/releases/sovereign-home-m1-aarch64.iso \
      | tee /work/releases/sovereign-home-m1-aarch64.iso.sha256
    ls -lah /work/releases/sovereign-home-m1-aarch64.iso
  '
