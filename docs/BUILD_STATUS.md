# Build Status

Updated: 2026-12-15

| Component | Status | Evidence |
|-----------|--------|----------|
| Git foundation | VERIFIED | commits on `main` |
| aarch64 ISO | VERIFIED | `releases/sovereign-home-m1-aarch64.iso.sha256` |
| aarch64 serial boot | VERIFIED | `tests/evidence/M1-2026-12-15-iso-boot-26.11.md` |
| aarch64 Plasma/Firefox/Dolphin/Konsole | VERIFIED | `tests/evidence/M1-2026-12-15-gui-smoke.md` |
| Installed-disk persistence | VERIFIED | `tests/evidence/M1-2026-12-15-persist-smoke.md` (CLI `nixos-install` → qcow2 → reboot) |
| x86_64 ISO build | VERIFIED | `releases/sovereign-home-m1-x86_64.iso.sha256` |
| x86_64 boot | NOT VERIFIED | No native x86 hypervisor run yet |
| Physical family HW | NOT APPLICABLE | Unknown |
| OrbStack Linux builder | Running (host Terminal) | Owner verified `orb status` + Docker Server; agent docker.sock still denied |

## M1 gate

Bootable personalized OS on aarch64 with desktop apps + installed-disk persistence: **complete** for VM scope.  
Physical HW + x86 boot remain open.

## Do not start yet

Home cloud (Nextcloud/Immich/Jellyfin) — still deferred per SPEC exclusions until you explicitly unlock M6/M7.
