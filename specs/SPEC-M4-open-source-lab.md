# SPEC-M4: Open Source Lab

## Specification ID

SPEC-M4-open-source-lab

## Original requirement IDs

REQ-LAB, REQ-INDEPENDENCE, REQ-PRIVACY, REQ-EXTENSIBLE

## User outcome

Owner can **discover → isolate → try → promote or remove** third-party open-source software in a disposable lab without risking family data or the personal desktop.

## Current verified state

VERIFIED — eval (`M4-M5-lab-smoke.md`); live ISO runtime (`M4-lab-runtime.md`: SSH, lab tools, synthetic candidate note, no Plasma / not home-cloud).

## Scope

- Lab profile/module distinct from `personal` / `family` / `vm-lab` (home-cloud)
- Documented workflow: candidate list → isolated VM or container → promote to a profile OR discard
- Negative test: lab stop/remove does not affect Plasma on `vm-dev` / personal profile
- Synthetic software only in automated tests (no untrusted install in CI without isolation)
- Capability registry optional later for “lab apps” (not required for M4 acceptance)

## Exclusions

- Kernel builds (M5)
- Production home-cloud providers (M7)
- Automatic promotion to family machines
- Running untrusted code on the macOS development host

## Dependencies

- M1 bootable OS VERIFIED
- M3 registry available (optional integration)

## Proposed implementation

- `modules/profiles/lab.nix` — packages/tools for evaluation (git, podman optional, build deps deferred)
- `machines/vm-oslab/` — disposable aarch64 NixOS config (headless)
- `machines/vm-oslab-iso/` — live ISO for QEMU smoke
- `docs/LAB.md` — owner runbook for discover→isolate→promote/remove
- Flake outputs `vm-oslab-toplevel` / `vm-oslab-iso` + eval + runtime smoke

## Acceptance criteria

1. `vm-oslab` evaluates
2. LAB.md documents the four-step workflow + recovery (discard VM)
3. personal/family profiles do not import oslab modules
4. Live ISO boots; lab tools present; no Plasma; evidence under `tests/evidence/`

## Negative tests

- Removing oslab machine config does not change `vm-dev` closure identity for desktop modules

## Stop conditions

- Do not install random upstream packages into personal/family profiles in this SPEC
