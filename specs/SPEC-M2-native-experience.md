# SPEC-M2: Native personal desktop experience

## Specification ID

SPEC-M2-native-experience

## Original requirement IDs

REQ-DESKTOP, REQ-PROFILES, REQ-OWNER-UX, REQ-INDEPENDENCE

## User outcome

Owner boots into Plasma and finds a recognizable personal workspace layout with discoverable app shortcuts for daily computing — without a custom desktop shell and without depending on the home-cloud stack.

## Current verified state

PARTIAL→VERIFIED for workspace dirs + desktop entries on live aarch64 ISO (`TEST-M2-WORKSPACE-SMOKE`). Kickoff click-through not automated.

## Scope

- Declarative owner workspace directories under `~/SovereignHome/`
- Desktop menu entries (Kickoff-discoverable) for those workspaces + core apps
- Expand `personal` profile; add stub `family` profile module (not enabled on vm-dev yet)
- One demonstrated workflow: open workspace root / Daily from a desktop entry
- Smoke checks via SSH on installed qcow2 or next ISO rebuild

## Exclusions

- Custom Plasma shell / dashboard portal
- Home cloud (Nextcloud/Immich/Jellyfin)
- Full family UX polish (REQ-FAMILY-UX remains later)
- Plasma Activity automation beyond upstream defaults
- Branding / visual theme overhaul

## Dependencies

- M1 aarch64 boot + Plasma VERIFIED
- NixOS modules under `modules/`

## Proposed implementation

Upstream Plasma + XDG desktop entries + systemd-tmpfiles for directories. Prefer `makeDesktopItem` and tmpfiles over plasma-manager or applet surgery.

## Security boundary

- No secrets; lab user only
- Workspace paths are empty synthetic dirs (no family data)
- Desktop entries launch Dolphin/Konsole/Firefox only — no shell exec of untrusted input

## Resource budget

- Negligible disk (<1 MB config); no extra services

## Acceptance criteria

1. After login as `owner`, `~/SovereignHome/{Daily,Development,Explore,Projects,Lab,Infrastructure}` exist
2. Kickoff/application menu lists Sovereign Home workspace entries
3. Activating “Daily Computing” opens Dolphin on `~/SovereignHome/Daily`
4. Native Plasma settings/launcher still work if custom entries are removed
5. Evidence recorded under `tests/evidence/` (not GREEN until smoke on real guest)

## Negative tests

- Removing workspace desktop entries does not break SDDM/Plasma start
- Do not claim family UX VERIFIED from owner-only layout

## Verification environment

QEMU aarch64 installed qcow2 and/or rebuilt ISO; SSH or serial smoke

## Recovery method

Rebuild from flake; NixOS generation rollback

## Required evidence

Revision, guest type (ISO vs installed), test id, commands/results, date, limitations

## Stop conditions

- Cannot rebuild guest and no existing installed disk → IMPLEMENTED config only; smoke BLOCKED
- Do not start M3/M6/M7 in this SPEC
