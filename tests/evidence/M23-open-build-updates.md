# M23 — Open-build updates

**Date:** 2026-12-16  
**SPEC:** SPEC-M23-open-build-updates  
**Status:** IMPLEMENTED (tooling + docs; live github: rebuild NOT TESTED)

## Evidence

| Artifact | Present |
|----------|---------|
| `docs/UPDATES.md` | yes |
| `modules/services/open-build-updates.nix` | yes |
| `scripts/ship-open-build.sh` | yes (refuses dirty/unpushed tree) |
| `.github/workflows/open-build.yml` | yes |
| personal/family `sovereign.updates.enable` | wired |

## Limitations

- Channel only advances when improvements are **committed and pushed** to `main`.
- ISO republish remains a maintainer step (`build-iso` + `release-manifest`).
