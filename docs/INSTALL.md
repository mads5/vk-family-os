# Installation Guide

## Editions

| Edition | Flake attr | Live media | Notes |
|---------|------------|------------|-------|
| Personal | `#vm-dev` (aarch64) / `#vm-dev-x86_64` | `sovereign-home-m1-*.iso` | Plasma + explore |
| Family | `#vm-family` | use Personal ISO + attr override | Non-technical desktop |
| Server | `#vm-server` | `sovereign-server-*.iso` (when built) | Headless services |

## Prerequisites

- UEFI firmware preferred (REQ-BOOT-UEFI).
- Disposable disk for first installs (do not wipe family data).
- 40+ GB free for Personal; 60+ GB for Server with media libraries.
- Network for first Nix store population (or offline store mirror).

## Build installer (developers)

```bash
./scripts/build-iso.sh                 # Personal aarch64 → releases/sovereign-home-m1-aarch64.iso
./scripts/release-manifest.sh          # refresh SHA-256 + MANIFEST
# Server ISO:
# nix build .#vm-server-iso --out-link result-server-iso
```

## Bootable USB

```bash
# Linux / macOS (destructive — confirm device)
diskutil list   # or lsblk
# EXAMPLE ONLY — replace diskN after visual confirmation
# sudo dd if=releases/sovereign-home-m1-x86_64.iso of=/dev/diskN bs=4m status=progress
```

Physical USB writes require explicit human confirmation (never automated against unknown disks).

## Scripted install (supported / VERIFIED on aarch64 UEFI QEMU)

1. Boot live ISO.
2. Partition GPT: ESP fat32 label `ESP`, root ext4 label `nixos`.
3. Mount root → `/mnt`, ESP → `/mnt/boot`.
4. Run:

```bash
sudo sovereign-install /mnt
# or: sudo SOVEREIGN_FLAKE_ATTR=vm-server sovereign-install /mnt
```

5. Reboot **without** media. Log in as `owner` (lab key/password policy).

Evidence: `tests/evidence/M11A-uefi-install-smoke.md`.

## Calamares GUI

Present on Personal live ISO. Path to Sovereign flake persistence is **NOT TESTED**. See `docs/CALAMARES.md`.

## First boot

See `docs/FIRST_BOOT.md`.
