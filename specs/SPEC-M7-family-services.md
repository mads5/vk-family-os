# SPEC-M7: Family cloud services (lab)

## Specification ID

SPEC-M7-family-services

## Original requirement IDs

REQ-NEXTCLOUD, REQ-IMMICH, REQ-JELLYFIN, REQ-SELFHOST, REQ-PRIVACY, REQ-INDEPENDENCE, REQ-BACKUP, REQ-DOCS-ARCHIVE

## User outcome

On the disposable **lab** host, owner can enable Nextcloud, Immich, and Jellyfin as **independent** providers (Podman), with fail-closed data gates and honest health — without coupling them to the Plasma desktop.

## Current verified state

VERIFIED — eval (`M7-family-cloud-smoke.md`); disk-backed lab runtime all three providers host HTTP OK (`M7-lab-runtime.md`). Guest binds `0.0.0.0` for QEMU hostfwd; Immich on dedicated podman network; synthetic data only.

## Scope

- Official upstream container images only (documented in SERVICES.md with source URLs)
- NixOS `virtualisation.oci-containers` (Podman backend) on `vm-lab`
- Lab binds guest `0.0.0.0` for QEMU hostfwd; firewall + Tailscale for privacy (not public internet)
- Synthetic data + lab-only secrets generated on host (never committed)
- Fail-closed: containers do not start without per-service ready markers
- `sovereign-svc-health` aliases for each provider unit
- Capability manifests on lab for discoverability (availability via local HTTP/health — no fake green)

## Exclusions

- Production credentials / family data migration
- Public internet exposure
- Desktop profile importing lab services
- Claiming Immich is a “sole photo copy”
- Custom auth protocols

## Dependencies

- M6 VERIFIED (Podman, lab host, health pattern)
- M3 registry available for optional lab manifests

## Image sources (upstream)

| Service | Image | Docs |
|---------|-------|------|
| Nextcloud | `docker.io/library/nextcloud` | https://hub.docker.com/_/nextcloud/ |
| Jellyfin | `docker.io/jellyfin/jellyfin` | https://jellyfin.org/docs/general/installation/container/ |
| Immich server | `ghcr.io/immich-app/immich-server` | https://docs.immich.app/install/docker-compose/ |
| Immich ML | `ghcr.io/immich-app/immich-machine-learning` | same |
| Immich DB | `ghcr.io/immich-app/postgres:14-vectorchord0.4.3-pgvectors0.2.0` (+ digest from release compose) | same |
| Immich Redis | `docker.io/valkey/valkey:9` (+ digest from release compose) | same |

## Acceptance criteria

1. Each provider has an enable option + data dirs under lab root
2. Missing ready marker → unit inactive (fail-closed)
3. `sovereign-svc-health` reports honest status
4. SERVICES.md lists ports, volumes, upstream docs
5. `vm-lab` evaluates with modules imported
6. Desktop (`personal`) still does not import family-cloud

## Negative tests

- Stop containers → lab SSH still works; personal desktop config unchanged
- No ready marker → provider units do not stay active

## Verification environment

Docker nix eval of `.#vm-lab-toplevel`; disk-backed QEMU lab (`scripts/qemu-lab-disk-smoke.sh`)

## Stop conditions

- Upstream docs change required keys/images → stop and re-read official compose before inventing
