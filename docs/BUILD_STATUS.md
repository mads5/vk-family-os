# Build Status

Updated: 2026-12-15

| Component | Status | Evidence |
|-----------|--------|----------|
| Git foundation | VERIFIED | commits on `main` |
| aarch64 ISO | VERIFIED | `cf6d84ee…` (M3) |
| aarch64 Plasma stack | VERIFIED | GUI evidence |
| Installed-disk persistence | VERIFIED | persist smoke |
| M3 capability registry | VERIFIED | `tests/evidence/M3-capability-smoke.md` |
| x86_64 boot | NOT VERIFIED | — |
| Physical family HW | NOT APPLICABLE | Unknown |

## M6 gate

| Component | Status | Evidence |
|-----------|--------|----------|
| Active spec | SPEC-M6-private-infra | `specs/SPEC-M6-private-infra.md` |
| Runtime ADR (Podman) | VERIFIED | `docs/adr/ADR-006-container-runtime.md` |
| `vm-lab` + lab-infra | VERIFIED | `.#vm-lab-toplevel` builds |
| Fail-closed + health | VERIFIED | pattern in module + eval |
| Tailscale client | VERIFIED* | *auth still out-of-band |
| Eval smoke | VERIFIED | `tests/evidence/M6-infra-smoke.md` |

## Roadmap

M6 eval VERIFIED → **M7** Nextcloud/Immich/Jellyfin as independent providers on `vm-lab` (optional: boot lab guest for runtime fail-closed demo).
