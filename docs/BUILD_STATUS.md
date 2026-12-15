# Build Status

Updated: 2026-12-15

| Component | Status | Evidence |
|-----------|--------|----------|
| Git foundation | VERIFIED | commits on `main` |
| aarch64 ISO | VERIFIED | `d200f277…` (`releases/sovereign-home-m1-aarch64.iso.sha256`); M2 Places/family |
| aarch64 serial boot | VERIFIED | `tests/evidence/M1-2026-12-15-iso-boot-26.11.md` |
| aarch64 Plasma/Firefox/Dolphin/Konsole | VERIFIED | `tests/evidence/M1-2026-12-15-gui-smoke.md` |
| Installed-disk persistence | VERIFIED | `tests/evidence/M1-2026-12-15-persist-smoke.md` |
| x86_64 ISO build | VERIFIED | `releases/sovereign-home-m1-x86_64.iso.sha256` |
| x86_64 boot | NOT VERIFIED | No native x86 hypervisor run yet |
| Physical family HW | NOT APPLICABLE | Unknown |
| OrbStack Linux builder | Running (host Terminal) | Agent docker.sock often denied |

## M1 gate

Bootable personalized OS on aarch64 (VM scope): **complete**.

## M2 gate

| Component | Status | Evidence |
|-----------|--------|----------|
| Active spec | SPEC-M2-native-experience | `specs/SPEC-M2-native-experience.md` |
| Owner workspaces + desktop entries | VERIFIED | `tests/evidence/M2-2026-12-15-workspace-smoke.md` |
| Family profile + `vm-family` | IMPLEMENTED | `machines/vm-family`, `modules/profiles/family.nix` |
| Dolphin Places + Kickoff seed | VERIFIED | `PLACES_OK` / `KICKOFF_SEED_OK` (activation race fixed) |
| GUI Wayland Dolphin/Konsole re-smoke | VERIFIED | `tests/evidence/M2-2026-12-15-wayland-apps.md` |

## Next (owner unlock)

Home cloud path **unlocked** after M2 Places/family land: active follow-on **SPEC-M6-private-infra** → then M7 Nextcloud/Immich/Jellyfin.  
Do not skip M6 storage/backup/network gates.

## Active after M2 close

`specs/SPEC-M6-private-infra.md`
