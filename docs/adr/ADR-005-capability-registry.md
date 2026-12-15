# ADR-005: Lightweight capability registry

## Status

Accepted (2026-12-15)

## Decision

M3 uses static JSON manifests + `sovereign-cap` CLI. Launch is desktop-id or allowlisted `/run/current-system/sw/bin/*` argv. No provider SDK until multiple real integrations share requirements.

## Consequences

- Honest availability from filesystem/desktop presence only
- User can register/unregister local manifests; system seeds are immutable via CLI
- Home-cloud services (M7) will add manifests later without changing desktop independence
