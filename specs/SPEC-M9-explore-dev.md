# SPEC-M9: Explore / developer experience

## Specification ID

SPEC-M9-explore-dev

## Original requirement IDs

REQ-DEV, REQ-SPACE, REQ-SCIENCE, REQ-PKM, REQ-LEARNING, REQ-OWNER-UX, REQ-OSS, REQ-INDEPENDENCE, REQ-EXTENSIBLE

## User outcome

Owner can use composable **explore/dev** tool profiles on the personal desktop (development, astronomy, science helpers, personal knowledge, learning) without requiring the family profile, home-cloud stack, or local AI.

## Current verified state

VERIFIED — eval (`tests/evidence/M9-explore-smoke.md`: host structure + Docker `vm-dev-toplevel` tools present; family negative no stellarium). Live ISO GUI smoke not required for this wave.

## Scope

- NixOS profiles: `developer`, `astronomy`, `science`, `pkm`, `learning`, plus meta `explore` that imports them
- Wire **personal** (`vm-dev` / ISO) to `explore`; **family** must not import explore/dev profiles
- Upstream packages only (nixpkgs); lean defaults suitable for QEMU ISO smoke
- Workspace dirs already present (`Development`, `Explore`, `Projects`) — document usage in `docs/EXPLORE.md`
- Capability registry seeds for primary desktop apps (honest availability)
- Host structure smoke + Docker eval of `vm-dev-toplevel` (binaries present)
- Optional live ISO smoke later (not required for first VERIFIED eval)

## Exclusions

- Family profile tool bloat / kids-first learning suite on `vm-family`
- Cloud SaaS PKM defaults; proprietary defaults without OPEN_SOURCE exception
- GPU astronomy catalogs / large dataset downloads in automated tests
- Full IDE marketplace / language-server farm (keep lean; extend later)
- Home automation (post-M10)
- M10 owner-away / family adoption gates

## Dependencies

- M1–M3 VERIFIED (boot, desktop, capability registry)
- M2 workspaces (`Development` / `Explore` / `Projects`)

## Proposed implementation

- `modules/profiles/{developer,astronomy,science,pkm,learning,explore}.nix`
- `modules/profiles/personal.nix` imports `explore.nix`
- Capability seeds under `modules/capabilities/seed/`
- `docs/EXPLORE.md` owner runbook
- `scripts/m9-explore-smoke.sh` (host | eval)

## Acceptance criteria

1. `explore` profile evaluates on `vm-dev`; named tools present on PATH / desktop
2. `family` does not import explore/dev profiles
3. EXPLORE.md documents profiles, independence, and how to drop a sub-profile
4. Host + eval smoke evidence under `tests/evidence/`
5. Requirement statuses updated (no silent drops)

## Negative tests

- `vm-family` toplevel does not include explore-only packages (spot-check)
- Stopping/removing explore packages does not affect Plasma base or lab providers

## Stop conditions

- Do not pull large astronomy/science datasets in CI
- Do not add proprietary SaaS API keys
- Do not make explore tools mandatory for family UX
