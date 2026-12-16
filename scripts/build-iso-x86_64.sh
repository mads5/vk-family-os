#!/usr/bin/env bash
# Build Personal x86_64 live ISO (flake-bundle) via amd64 Nix container.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
docker volume inspect sovereign-nix-amd64 >/dev/null 2>&1 || docker volume create sovereign-nix-amd64 >/dev/null
docker run --rm --platform linux/amd64 --security-opt seccomp=unconfined \
  -v "${ROOT}:/work" \
  -v sovereign-nix-amd64:/nix \
  -w /work \
  nixos/nix \
  sh -c '
    set -euo pipefail
    nix --extra-experimental-features "nix-command flakes" build .#packages.x86_64-linux.vm-dev-iso \
      --option sandbox false -L --option filter-syscalls false \
      --out-link /work/result-iso-x86_64
    rm -f /work/releases/sovereign-home-m1-x86_64.iso
    cp -L /work/result-iso-x86_64/iso/*.iso /work/releases/sovereign-home-m1-x86_64.iso
    chmod 644 /work/releases/sovereign-home-m1-x86_64.iso
    sha256sum /work/releases/sovereign-home-m1-x86_64.iso \
      | tee /work/releases/sovereign-home-m1-x86_64.iso.sha256
    ls -lah /work/releases/sovereign-home-m1-x86_64.iso
  '
