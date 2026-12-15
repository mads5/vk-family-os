# SPEC-M3: Capability Registry MVP

## Specification ID

SPEC-M3-capability-registry

## Original requirement IDs

REQ-INDEPENDENCE, REQ-EXTENSIBLE, REQ-DESKTOP, REQ-OWNER-UX

## User outcome

Owner can list, inspect status, launch, and unregister **real** local capabilities from a small registry — without a provider framework, without fake health, and without the home server.

## Current verified state

VERIFIED — guest `sovereign-cap` list/status/launch dry-run + negative register; host unit tests (`tests/evidence/M3-capability-smoke.md`, 2026-12-15)

## Scope

- Manifest schema (id, provider, launch, availability, dataOwner, lifecycle, integrationLevel)
- System-seeded capabilities: Firefox, Dolphin, Konsole, Sovereign Home (desktop entry)
- CLI `sovereign-cap`: `list`, `show`, `status`, `launch`, `register`, `unregister`
- Integration level **0** (direct launch) only
- User-local register/unregister under `~/.config/sovereign-home/capabilities/`
- Negative test: reject manifests with shell/`sh -c` / non-allowlisted exec

## Exclusions

- Levels 2–4 provider abstractions
- Nextcloud/Immich/Jellyfin (M7; may register later)
- Custom portal UI
- Kernel Lab / Open Source Lab workflows (M4/M5)
- Claiming service health without a real probe

## Dependencies

- M1 desktop stack VERIFIED
- M2 desktop entries present on personal profile

## Proposed implementation

NixOS module installs allowlisted JSON manifests into `/etc/sovereign-home/capabilities/` plus `sovereign-cap` (Python 3). Launch via existing `.desktop` files only for seeds.

## Security boundary

- No arbitrary shell in manifests
- `launch.kind=desktop` requires safe desktop id charset + existing file
- `launch.kind=exec` (if used) only absolute paths under `/run/current-system/sw/bin/`
- Registry failure must not break Plasma

## Resource budget

- Negligible; no extra daemons

## Acceptance criteria

1. `sovereign-cap list` shows ≥4 seeded capabilities
2. `sovereign-cap status firefox` reports available/unavailable honestly
3. `sovereign-cap launch` starts via desktop id (or dry-run proves argv) without shell
4. Invalid manifest rejected on `register`
5. `unregister` removes user capability only; system seeds remain
6. Evidence under `tests/evidence/`

## Negative tests

- Manifest with `"exec": "sh -c '…'"` rejected
- Missing desktop id → status unavailable (not fake green)
- Empty/corrupt JSON rejected

## Verification environment

Live ISO or installed aarch64 guest via SSH; or host dry-run of validator unit tests

## Recovery method

Remove `~/.config/sovereign-home/`; rebuild system for seeds

## Required evidence

Revision, guest/host, commands+output, date, limitations

## Stop conditions

- Do not build a generic multi-provider SDK in this SPEC
- Do not start M6 implementation inside this SPEC (handoff after acceptance)
