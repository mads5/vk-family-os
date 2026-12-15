# SPEC-M13: Sovereign Home Server

## Requirement IDs

REQ-SERVER-DEPLOY, REQ-SELFHOST, REQ-INDEPENDENCE

## Outcome

Persistent server edition distinct from disposable lab ISO.

## Acceptance

1. `nixosConfigurations.vm-server` with `/var/lib/sovereign-home/server` data root.
2. Family cloud providers available under fail-closed markers.
3. Install path via `SOVEREIGN_FLAKE_ATTR=vm-server`.
4. Eval and/or install persistence evidence.

## Status

IMPLEMENTED config; eval/runtime evidence tracked in BUILD_STATUS.
