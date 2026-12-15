# Environment

Last inspected: 2026-12-15

## Roles (distinct machines)

| Role | Identity | Arch | Notes |
|------|----------|------|-------|
| Development host | macOS 27.2.1 MacBook Air (M5), 16 GB | arm64 (Darwin) | Cursor runs here. Not a family Linux target. |
| Linux build host | OrbStack machine `fedora` (Fedora 44) | aarch64 | Disposable builder candidate. ~7.8 GiB RAM, large disk. |
| Container runtime | Docker via OrbStack | aarch64 Linux | Available; do not mount host secrets into untrusted builds. |
| Hypervisor | OrbStack 2.2.5 | — | QEMU/UTM not installed; OrbStack present. |
| Target workstation | Provisional VM `vm-dev` | aarch64-linux | First boot target. |
| Family devices | UNKNOWN | UNKNOWN | Physical compatibility UNVERIFIED. |
| Home server | NOT PROVISIONED | — | M6+ |
| AI compute node | NOT PROVISIONED | — | M8+ |

## Tooling on development host

- Present: Docker CLI, OrbStack (`orb`), git
- Absent: Nix, QEMU, UTM, Podman CLI

## Safe execution boundary

- Working tree: `/Users/veerkalantri/src/sovereign-home` only for product work.
- Upstream kernel mirror (optional later): `/Users/veerkalantri/src/linux` — read-only for Kernel Lab; do not contaminate with OS product files.
- Synthetic data only under `tests/` / disposable VM disks.
- No SSH keys, cloud tokens, browser profiles, or family data mounted into builders by default.

## Controlled side effects log

| Action | Status |
|--------|--------|
| Create sibling repo | Done |
| Install Nix on OrbStack Fedora | SKIPPED — prefer disposable `nixos/nix` container |
| Pull `nixos/nix` Docker image | Done (Nix 2.36.1) |
| Build ISO (26.11) | Done — see `releases/MANIFEST.md` |
| QEMU serial boot smoke | Done — login shell verified |
| Graphical desktop boot | Pending |
| Create OrbStack NixOS guest from ISO | Not supported by `orb create`; use QEMU/UTM |
