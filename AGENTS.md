# Sovereign Home — Agent Instructions

Personalized family Linux OS platform. Upstream foundation + owned configuration.
Temporary name: `sovereign-home`. Branding deferred.

## Product

Independently deployable personalized Linux OS (not a portal, Compose repo, or kernel fork).
First major milestone: bootable OS artifact (M1).

## Authority

- Constitution: user-provided Engineering Constitution v15 (do not duplicate here).
- Requirements: `docs/REQUIREMENTS.md` (stable IDs; never silently drop).
- Architecture: `docs/ARCHITECTURE.md` + `docs/adr/`.
- Active work: **M11A** installable OS (`specs/SPEC-M11A-installable-os.md`; see `docs/DEPLOYMENT_GAP_AUDIT.md`). M0–M10 eval complete but not a shippable install product.
- Evidence: `docs/BUILD_STATUS.md` + `tests/evidence/`. GREEN = VERIFIED with full evidence fields.

## Priority

Safety/data → security/privacy → requirements → recoverability → reliability → usability → maintainability → performance → extensibility → convenience → polish.

## Upstream-first

Prefer upstream feature → config → extension → small integration → custom → fork (last).
Production kernel patch count: **zero**. Kernel experiments belong in Kernel Lab (isolated).

## Safety

- Never commit secrets, keys, tokens, or family data.
- Synthetic test data only.
- Controlled side effects need assessment; destructive ops need explicit per-action approval.
- Do not infer family hardware from the macOS development host.
- Do not mark VERIFIED without current scoped evidence.

## Milestones

M0 foundation → M1 bootable OS → M2 desktop → M3 registry → M4 Lab → M5 Kernel Lab → M6 infra → M7 family services → M8 AI → M9 explore/dev → M10 family-ready.

Do not install the home-cloud stack before M1 works.

## Repo boundary

This repository is the product. The checkout at `../linux` is upstream kernel source for Kernel Lab later — do not implement the OS inside it.
