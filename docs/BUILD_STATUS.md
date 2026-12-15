# Build Status

Updated: 2026-12-15

| Component | Status | Evidence |
|-----------|--------|----------|
| Repository scaffolding | VERIFIED | git `18f799a` + follow-ups |
| Requirements register | IMPLEMENTED | `docs/REQUIREMENTS.md` |
| Foundation = NixOS 26.11 | DESIGN ADDRESSED | ADR-001 |
| aarch64 ISO | VERIFIED | `releases/*.sha256` + MANIFEST |
| QEMU serial login | VERIFIED | `tests/evidence/M1-2026-12-15-iso-boot-26.11.md` |
| Plasma + Firefox + Dolphin + Konsole | VERIFIED* | `tests/evidence/M1-2026-12-15-gui-smoke.md` (*headless Wayland) |
| x86_64 ISO config eval | VERIFIED | label `sovereign-home-m1-iso-x86_64` |
| x86_64 ISO artifact | IN PROGRESS | `releases/build-iso-x86_64.log` (amd64 emulation) |
| Installed-disk reboot persistence | NOT VERIFIED | Live ISO only |
| Physical hardware | NOT APPLICABLE | Unknown |

## M1 acceptance

| Criterion | Status |
|-----------|--------|
| Flake evaluates | VERIFIED |
| Artifact + checksum | VERIFIED (aarch64) |
| Boots to login | VERIFIED |
| Plasma session | VERIFIED |
| Browser / terminal / files apps | VERIFIED (Firefox screenshot; Dolphin/Konsole on Wayland) |
| Networking | VERIFIED |
| Reboot persistence | NOT VERIFIED |
| Supported channel | VERIFIED (26.11) |

## Next

1. Finish x86_64 ISO build (or mark BLOCKED if emulation too slow).
2. Installed qcow reboot persistence smoke.
3. Then M2 / capability work — home cloud still deferred until you approve.
