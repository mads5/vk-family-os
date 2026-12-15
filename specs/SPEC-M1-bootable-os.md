# SPEC-M1: Bootable personalized Linux OS v0.1

## Specification ID

SPEC-M1-bootable-os

## Original requirement IDs

REQ-OS-BOOT, REQ-DESKTOP, REQ-PROFILES, REQ-UPDATES, REQ-KERNEL-PROD, REQ-REPRO, REQ-INDEPENDENCE, REQ-OSS

## User outcome

Owner can build a personalized NixOS installation artifact and boot it to a usable Plasma desktop (login, browser, terminal, files, network) on a provisional aarch64 VM.

## Current verified state

aarch64 ISO + Plasma/Firefox/Dolphin/Konsole + installed-disk persistence VERIFIED (QEMU HVF).  
x86_64 ISO boot VERIFIED (QEMU TCG BIOS CDROM + SSH identity; see `tests/evidence/M1-x86_64-boot-smoke.md`). Physical HW NOT APPLICABLE.

## Scope

- NixOS flake with pinned nixpkgs
- Machine `vm-dev` (aarch64-linux)
- Profiles: minimal `base` + `desktop-plasma` + `personal`
- Artifact: `qemu-efi` and/or `iso` image variant
- Evidence recording under `tests/evidence/` and `releases/`

## Exclusions

- Nextcloud/Immich/Jellyfin/Tailscale/AI/Lab/Kernel Lab
- Physical hardware certification
- Custom kernel patches
- Family data migration
- Byte-for-byte bit-reproducible builds (rebuildable config is the M1 bar)

## Dependencies

- Linux builder with Nix (OrbStack Fedora)
- Sufficient RAM/disk for image build
- Hypervisor capable of booting the artifact (OrbStack VM or equivalent)

## Proposed implementation

NixOS modules + flake outputs; build via `nix build` of `system.build.images.*` or equivalent isoImage attribute.

## Security boundary

- No real secrets in repo; VM user password is a documented **dev-only** hash for disposable VMs, rotated before any family use
- Synthetic hostname/user (`owner` / `sovereign-vm`)
- No production credentials
- Builds run on Linux builder without mounting host home secrets

## Resource budget

- Build: up to ~50 GB store, prefer ≥8 GB RAM (raise OrbStack RAM if OOM)
- Runtime VM smoke: ≥4 GB RAM guest

## Acceptance criteria

1. Flake evaluates for `aarch64-linux`
2. Image artifact produced with checksum recorded
3. Guest boots to login
4. Plasma session starts
5. Firefox and terminal launch
6. File manager works
7. Network reaches a known endpoint (e.g. ping/curl)
8. Reboot preserves user home
9. Evidence entry filled (not GREEN until 3–8 pass)

## Negative tests

- Invalid flake module fails evaluation (caught by check)
- Do not claim VERIFIED if only ISO file exists without boot

## Verification environment

OrbStack Fedora builder + NixOS aarch64 guest (provisional)

## Recovery method

Previous `releases/` artifact; NixOS boot generation after install; rebuild from flake.lock

## Required evidence

Source revision, nixpkgs input, config path, builder host, test IDs, results, date, limitations

## Stop conditions

- OOM/disk exhaustion after one RAM/disk adjustment attempt → BLOCKED with exact error
- Missing hypervisor for boot → artifact may be IMPLEMENTED; boot remains BLOCKED
- Do not proceed to home-cloud install in this SPEC
