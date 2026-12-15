# Build Status

Updated: 2026-12-15 (M11A UEFI helper E3)

| Component | Status | Evidence |
|-----------|--------|----------|
| M1–M3 | VERIFIED | prior evidence |
| M6 private infra | VERIFIED | `tests/evidence/M6-infra-smoke.md` |
| M7 family services (eval) | VERIFIED | `tests/evidence/M7-family-cloud-smoke.md` |
| M7 lab runtime | VERIFIED | `tests/evidence/M7-lab-runtime.md` (NC/JF/Immich host HTTP) |
| x86_64 boot | VERIFIED | `tests/evidence/M1-x86_64-boot-smoke.md` (TCG BIOS + SSH) |

## M4 / M5

| Component | Status | Evidence |
|-----------|--------|----------|
| SPEC-M4 Open Source Lab (eval) | VERIFIED | `tests/evidence/M4-M5-lab-smoke.md` |
| SPEC-M4 Open Source Lab (runtime) | VERIFIED | `tests/evidence/M4-lab-runtime.md` |
| SPEC-M5 Kernel Lab (eval) | VERIFIED | `tests/evidence/M4-M5-lab-smoke.md` |
| SPEC-M5 Kernel Lab (runtime) | VERIFIED | `tests/evidence/M5-lab-runtime.md` |
| Production kernel patches | **0** | ADR-003 |

## M8

| Component | Status | Evidence |
|-----------|--------|----------|
| SPEC-M8 AI local (eval) | VERIFIED | `tests/evidence/M8-ai-smoke.md` |
| SPEC-M8 AI local (runtime) | VERIFIED | `tests/evidence/M8-ai-runtime.md` (Ollama; no model pull) |

## M9

| Component | Status | Evidence |
|-----------|--------|----------|
| SPEC-M9 Explore/dev (eval) | VERIFIED | `tests/evidence/M9-explore-smoke.md` |
| SPEC-M9 Explore/dev (live ISO GUI) | NOT VERIFIED | optional; eval covers PATH/desktop seeds |

## M10

| Component | Status | Evidence |
|-----------|--------|----------|
| SPEC-M10 Family-ready (eval) | VERIFIED | `tests/evidence/M10-family-smoke.md` |
| SPEC-M10 live soak / real restore | NOT VERIFIED | design only; see FAMILY.md limitations |

## V2 deployment (M11+)

| Component | Status | Evidence |
|-----------|--------|----------|
| Deployment gap audit | DONE | `docs/DEPLOYMENT_GAP_AUDIT.md` |
| SPEC-M11A Installable OS | VERIFIED (VM E3 aarch64) | `specs/SPEC-M11A-installable-os.md` |
| Flake install helper on ISO | VERIFIED | `modules/installer/flake-bundle.nix`; ISO SHA `d4e9e7c7…` |
| `#vm-dev-x86_64` toplevel eval | VERIFIED | `tests/evidence/M11A-install-smoke.md` (amd64 Docker) |
| UEFI clean-disk + `sovereign-install` | VERIFIED | `tests/evidence/M11A-uefi-install-smoke.md` (aarch64 HVF; helper path) |
| Calamares → Sovereign persist | NOT TESTED | gap audit |
| x86_64 UEFI install smoke | NOT VERIFIED | script supports `ARCH=x86_64`; TCG deferred |

## Roadmap

**Active: M11A closing** — aarch64 scripted E3 VERIFIED; Calamares and x86 UEFI still open. Next: M11B physical (human auth), M13 server, M14 remote access.
