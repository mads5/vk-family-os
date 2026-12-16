# Environment

Last inspected: 2026-12-15

## Roles (distinct machines)

| Role | Identity | Arch | Notes |
|------|----------|------|-------|
| Development host | macOS 27.2.1 MacBook Air (M5), 16 GB | arm64 (Darwin) | Cursor runs here. Not a family Linux target. |
| Linux build host | OrbStack machine `fedora` (Fedora 44) | aarch64 | Disposable builder candidate. ~7.8 GiB RAM, large disk. |
| Container runtime | Docker via OrbStack | aarch64 Linux | Available; do not mount host secrets into untrusted builds. |
| Hypervisor | Homebrew QEMU + OrbStack 2.2.5 | — | QEMU aarch64 HVF used for M1 smoke. OrbStack Running in host Terminal (2026-12-15); Cursor agent may still lack docker.sock access. |
| Target workstation | Provisional VM `vm-dev` | aarch64-linux | First boot target. |
| Family devices | UNKNOWN | UNKNOWN | Physical compatibility UNVERIFIED. |
| Home server | NOT PROVISIONED | — | M6+ |
| Local AI (desktop) | EVERY DESKTOP | Ollama on personal/family (+ OrbStack `vk`) | M22 — persistent |
| AI compute node (optional) | OPTIONAL | `vm-ai` / AI ISO (QEMU) | M8 — heavier/isolated experiments |

## Tooling on development host

- Present: Docker CLI, OrbStack (`orb`), git
- Present also: Homebrew QEMU (`qemu-system-aarch64` / `x86_64`)
- Absent: Nix (host), UTM, Podman CLI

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
| Graphical desktop boot | Done — see GUI smoke evidence |
| Installed-disk persistence smoke | Done — CLI nixos-install into qcow2 |
| Create OrbStack NixOS guest from ISO | Not supported by `orb create`; use QEMU/UTM |
| OrbStack machine `vk` + VK OS guest apps | Done — `scripts/orb-vk-install.sh` (LXC overlay; product name VK OS) |
| Restart OrbStack this session | Done by owner in host Terminal (`orb status` → Running; Docker Server OK) |
| Cursor agent → docker.sock | BLOCKED — permission denied from agent sandbox even when host OrbStack is Running |
