# Build Status

Updated: 2026-12-15

| Component | Status | Evidence |
|-----------|--------|----------|
| M1–M3 | VERIFIED | prior evidence |
| M6 private infra | VERIFIED | `tests/evidence/M6-infra-smoke.md` |
| M7 family services | VERIFIED* | `tests/evidence/M7-family-cloud-smoke.md` (*eval; no live image pull) |
| x86_64 boot | NOT VERIFIED | — |

## M7 gate

| Component | Status | Evidence |
|-----------|--------|----------|
| Active spec | SPEC-M7-family-services | `specs/SPEC-M7-family-services.md` |
| Nextcloud / Immich / Jellyfin | VERIFIED (eval) | official images in `family-cloud.nix` |
| Fail-closed + localhost | VERIFIED | ready markers + 127.0.0.1 binds |
| Desktop independence | VERIFIED | personal profile unchanged |

## Roadmap

Optional: boot `vm-lab` and exercise `.ready` + container pull. Then M8 AI / M4 Lab / M10 family-ready as prioritized.
