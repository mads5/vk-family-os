# ADR-004: Image build via nixpkgs image modules

## Status

Accepted (2026-12-15)

## Decision

M1 uses NixOS installer ISO via `system.build.isoImage` from
`installation-cd-graphical-calamares-plasma6.nix` (flake package `vm-dev-iso`).

Also accepted for later: nixpkgs **`system.build.images`** / `nixos-rebuild build-image`
(qemu-efi etc.). Community `nixos-generators` is deprecated since NixOS 25.05.

## Build host

Prefer disposable Linux Nix (`nixos/nix` container on OrbStack) over macOS-native Nix
and over `curl|sh` host installs.
