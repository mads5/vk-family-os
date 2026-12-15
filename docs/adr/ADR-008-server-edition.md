# ADR-008: Server edition vs lab host

## Status

Accepted — 2026-12-15

## Context

M6–M7 proved Podman family services on disposable `vm-lab`. M13 requires a persistent, independently deployable home server that is not “the lab ISO with a different name.”

## Decision

- Keep `vm-lab` as disposable Lab.
- Add `vm-server` / profile `server` with data root `/var/lib/sovereign-home/server`.
- Reuse `lab-infra` + `family-cloud` modules (fail-closed `.ready` markers) to avoid a second container stack.
- Tailscale via `sovereign.tailscale` (M14); lab’s built-in Tailscale toggle disabled on server profile to avoid double config.

## Consequences

- Same provider images as lab; operational docs differ (persistence, backups).
- Promoting lab→server remains a human ops choice (copy data + rebuild), not automatic.
