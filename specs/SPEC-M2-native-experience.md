# SPEC-M2: Native personal desktop experience

## Specification ID

SPEC-M2-native-experience

## Original requirement IDs

REQ-DESKTOP, REQ-PROFILES, REQ-OWNER-UX, REQ-INDEPENDENCE

## User outcome

Owner boots into Plasma and finds a recognizable personal workspace layout with discoverable app shortcuts for daily computing — without a custom desktop shell and without depending on the home-cloud stack.

## Current verified state

- Workspace dirs + desktop entries: VERIFIED on live ISO (`TEST-M2-WORKSPACE-SMOKE`)
- Family profile + `vm-family` machine: IMPLEMENTED (guest smoke pending rebuild)
- Dolphin Places + Kickoff favorites seed: IMPLEMENTED (guest smoke pending rebuild)
- Wayland Dolphin/Konsole GUI probe fix: IMPLEMENTED (`70bd0cf`); re-smoke pending

## Scope

- Declarative owner workspace directories under `~/SovereignHome/`
- Desktop menu entries for workspaces + core apps
- `family` profile on separate `vm-family` (no Lab/Kernel paths; no wheel)
- Dolphin Places + Kickoff favorites seed (upstream config files; no custom shell)
- One demonstrated workflow: open workspace root / Daily from a desktop entry
- Smoke checks via SSH on live ISO / installed guest

## Exclusions

- Custom Plasma shell / dashboard portal
- Full family UX polish (REQ-FAMILY-UX continues in M10)
- Plasma Activity automation beyond seeded favorites
- Branding / visual theme overhaul
- Home cloud implementation belongs in SPEC-M6/M7 (unlocked after this SPEC)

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
