# Build Status

Updated: 2026-12-15

| Component | Status | Evidence |
|-----------|--------|----------|
| Git foundation | VERIFIED | commits on `main` |
| aarch64 ISO | VERIFIED | `cf6d84ee…` (M3 registry included) |
| aarch64 Plasma stack | VERIFIED | GUI + Wayland app evidence |
| Installed-disk persistence | VERIFIED | persist smoke |
| x86_64 boot | NOT VERIFIED | — |
| Physical family HW | NOT APPLICABLE | Unknown |

## M2 gate

Complete for scoped personal/family desktop experience (see prior evidence under `tests/evidence/M2-*`).

## M3 gate

| Component | Status | Evidence |
|-----------|--------|----------|
| Active spec | SPEC-M3-capability-registry | `specs/SPEC-M3-capability-registry.md` |
| Registry CLI + seeds | VERIFIED | guest `sovereign-cap list` ≥4 |
| Host validator tests | VERIFIED | unit tests in M3 smoke |
| Guest `sovereign-cap` smoke | VERIFIED | `tests/evidence/M3-capability-smoke.md` |

## Roadmap

M3 guest VERIFIED → **SPEC-M6-private-infra** → M7 Nextcloud/Immich/Jellyfin (owner-unlocked; do not skip M6 gates).
