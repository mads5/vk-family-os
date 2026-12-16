# SPEC-M11A: Installable OS (VM gate)

## Specification ID

SPEC-M11A-installable-os

## Original / new requirement IDs

REQ-OS-BOOT, REQ-INSTALL-ARTIFACT, REQ-INSTALL-UX, REQ-INSTALL-PERSISTENCE, REQ-BOOT-UEFI, REQ-RELEASE, REQ-UPDATE-ROLLBACK, REQ-REPRO

## User outcome

Owner can build a Sovereign Home **Personal** installation artifact, install it onto a **clean disposable disk** in a declared VM environment (prefer **x86_64 UEFI**), remove installation media, reboot, and land in the personalized OS (Plasma + personal/explore profile), not a generic empty NixOS.

## Current verified state

- Live ISO personalized: E2 aarch64 HVF; E2 x86_64 TCG BIOS (SSH).
- Installed persistence: E3 aarch64 QEMU UEFI via **`sovereign-install`** on flake-bundle ISO (`tests/evidence/M11A-uefi-install-smoke.md`, 2026-12-15). Prior CLI `nixos-install --flake` path also E3.
- x86_64 UEFI install: **VERIFIED** E3 via TCG + monitor sendkey + `sovereign-install` (`tests/evidence/M11A-uefi-x86-install-smoke.md`, 2026-12-15).
- Flake-bundle + helper shipped on aarch64 ISO (SHA `d4e9e7c7b825e6b03a55bd608771750b4ebbb0bdbfe3f165b89f855083b2cd97`) and x86 ISO (SHA `60ea18e0…`).
- `#vm-dev-x86_64` toplevel eval: VERIFIED (Docker amd64).
- Calamares presence probe: **PARTIAL** (`tests/evidence/M11A-calamares-probe.md` — bin OK; bridge missing until aarch64 ISO rebuild). GUI persist: **NOT TESTED**.

## Scope

- Audit + document live vs installed configuration gap
- Installer helper that performs flake-based install of Personal edition (`#vm-dev` or dedicated installer config)
- Bundle flake sources on ISO (or equivalent) so install does not require Cursor host paths
- x86_64 UEFI QEMU install smoke (scripted path) → evidence E3
- Separate label for Calamares GUI evidence when added
- Release naming/checksum notes for the candidate artifact
- Do **not** claim physical hardware (M11B)

## Exclusions

- Physical USB/disk (needs human authorization)
- Family/Server edition installers (follow-on)
- Tailscale enrollment, mobile clients, real AI models
- Secure Boot production claim
- Dual-boot with existing OS

## Dependencies

- Existing `vm-dev` / `vm-dev-iso*` 
- `docs/DEPLOYMENT_GAP_AUDIT.md`
- ADR-004 (ISO build)

## Proposed implementation

- `modules/installer/` — embed flake tree + `sovereign-install` wrapper
- Wire into `vm-dev-iso` / `vm-dev-iso-x86_64` (and/or new `personal-installer-x86_64`)
- `scripts/qemu-uefi-install-smoke.sh` — UEFI + clean disk + flake install + reboot without media
- Evidence: `tests/evidence/M11A-install-persist-*.md`
- Docs: update `INSTALLATION` section / HARDWARE matrix stub

## Acceptance criteria

1. Scripted flake install from live ISO onto clean qcow2 completes on **x86_64 UEFI** QEMU (or documented blocker if TCG/firmware prevents).
2. Boot without ISO; hostname/profile markers match Sovereign Personal (`/etc/NIXOS`, personal workspaces or profile marker).
3. Lab disposable password documented; not presented as production.
4. Calamares path either proven separately or explicitly **NOT TESTED** in evidence.
5. Gap audit + this SPEC committed; BUILD_STATUS shows M11A status honestly.

## Negative tests

- Boot without completing install must not leave a “fake installed” claim.
- Install must not require `/Users/...` Cursor paths on the guest.

## Stop conditions

- No physical disk wipe
- No Secure Boot disable on real firmware without approval
- Do not mark E4 from VM results
