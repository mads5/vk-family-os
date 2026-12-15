# SPEC-M10: Family-ready adoption gate

## Specification ID

SPEC-M10-family-ready

## Original requirement IDs

REQ-FAMILY-UX, REQ-OWNER-AWAY, REQ-UPDATES, REQ-BACKUP, REQ-INDEPENDENCE, REQ-PRIVACY, REQ-OSS

## User outcome

Family members can use a simple Plasma desktop for daily files/photos/media/docs **without the owner present**, and a trusted technician can recover the machine offline using documented generation rollback + lab root access — without Cursor, local AI, or the home-cloud stack.

## Current verified state

VERIFIED — eval (`tests/evidence/M10-family-smoke.md`: viewers, FAMILY-HELP, milestone=M10; negatives no stellarium/ollama/nextcloud). Not a timed 30-day soak; no real family data restore.

## Scope

- Family UX polish on `vm-family`: lean media/doc viewers; Help workspace with offline guide; Kickoff favors non-tech apps
- Owner-away runbook (`docs/FAMILY.md`) + family section in `docs/RECOVERY.md`
- Explicit non-goals while owner away: no auto-upgrade; lab/cloud optional and independent
- Bootloader generation retention for rollback (`configurationLimit`)
- Host structure smoke + Docker eval of `vm-family-toplevel` (packages + help artifact + negatives)
- Update REQ statuses; risk R08 mitigation notes

## Exclusions

- Real family data migration or production cloud restore
- LUKS key escrow / physical HW certification
- 30 calendar days of live soak testing (document the *design* for 30-day usability; do not fake a timed soak)
- Home automation (post-M10)
- Making explore/AI/lab packages part of family profile
- Automatic unattended NixOS upgrades

## Dependencies

- M2 family profile + workspaces
- M1 generation/bootloader path (REQ-UPDATES design)
- M6–M7 lab independence (desktop works without cloud)

## Proposed implementation

- Enhance `modules/profiles/family.nix` (+ optional `family-help` experience module)
- `docs/FAMILY.md`, extend `docs/RECOVERY.md`
- `scripts/m10-family-smoke.sh` (host | eval)

## Acceptance criteria

1. `vm-family` evaluates with family viewers + Help guide present
2. Family profile still does not import explore / AI / lab-infra / family-cloud
3. FAMILY.md documents owner-away + trusted-tech recovery steps offline
4. Eval smoke evidence under `tests/evidence/`
5. Requirement IDs updated (no silent drops)

## Negative tests

- No stellarium / ollama / nextcloud units on family toplevel
- Konsole not required in Kickoff favorites

## Stop conditions

- Do not claim production family data is safe to migrate
- Do not enable auto-upgrade in this SPEC
- Do not put real secrets or family PII in git
