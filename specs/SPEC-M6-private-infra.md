# SPEC-M6: Private infrastructure (prelude to family services)

## Specification ID

SPEC-M6-private-infra

## Original requirement IDs

REQ-TAILSCALE, REQ-BACKUP, REQ-PRIVACY, REQ-SELFHOST, REQ-NEXTCLOUD, REQ-IMMICH, REQ-JELLYFIN, REQ-INDEPENDENCE

## User outcome

A disposable lab host can run private networking, fail-closed storage mounts, and backup scaffolding so Nextcloud / Immich / Jellyfin can be added as **independent** providers (M7) without becoming the desktop.

## Current verified state

VERIFIED (eval scope) — Podman ADR, `vm-lab` toplevel builds with Podman + `sovereign-svc-health` + fail-closed demo unit + Tailscale client; evidence `tests/evidence/M6-infra-smoke.md`. Limitations: no live guest boot of fail-closed marker; Tailscale auth not exercised; M7 images not pulled.

## Scope (this SPEC)

- Choose deployment runtime (prefer Podman or NixOS containers; no Kubernetes)
- Document storage ownership + fail-closed mount pattern (design + one disposable test)
- Tailscale client on a lab VM **or** documented BLOCKED with alternative
- Backup target layout (synthetic data only); no production credentials
- One health-check pattern reused by M7 providers

## Exclusions (until M7 SPEC)

- Full Nextcloud/Immich/Jellyfin production deploy (M7)
- Family data migration
- Public exposure of services
- Custom auth protocols

## Dependencies

- M1 bootable OS VERIFIED
- M2 personal + family profiles IMPLEMENTED
- Explicit owner unlock (this session)

## Proposed implementation

NixOS modules under `modules/services/` + `docs/SERVICES.md` rows; Podman quadlets or `virtualisation.oci-containers` with pinned images from official docs only.

## Security boundary

- Synthetic data only
- No secrets in git
- Services bind to Tailscale/private addresses by default
- Desktop remains usable if services stop

## Resource budget

- Lab VM: ≤4 GB RAM for infra smoke; storage quotas TBD in HARDWARE.md

## Acceptance criteria

1. ADR or SERVICES.md records runtime choice + reconsideration triggers
2. Mount-missing fail-closed demo in disposable env (or DESIGN + BLOCKED with reason)
3. At least one container/service health check returns honest status (no fake green)
4. Recovery notes in `docs/RECOVERY.md` updated for lab scope
5. M7 SPEC can start without inventing image names

## Negative tests

- Stopping the lab service does not break Plasma login
- Missing data directory prevents service start (fail-closed)

## Verification environment

OrbStack Linux builder + QEMU aarch64 lab VM

## Recovery method

Rebuild from flake; discard lab volumes

## Required evidence

Revision, image digests/versions, test ids, date, limitations

## Stop conditions

- Official upstream docs conflict with assumed keys → stop and use docs only
- Do not migrate family photos in this SPEC
