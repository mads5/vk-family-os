# Build Status

Updated: 2026-12-15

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

## Roadmap

M0–M10 eval path complete (M10 = family-ready design + eval). Optional: live family ISO GUI smoke, physical HW, real backup restore.
