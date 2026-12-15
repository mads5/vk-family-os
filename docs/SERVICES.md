# Service Catalog

Home-cloud path: **SPEC-M6** (infra) then **M7** (providers). Desktop stays independent (`vm-dev` / personal profile does not import lab infra).

## Runtime

| Choice | Value | ADR |
|--------|-------|-----|
| Containers | Podman (`virtualisation.podman` + oci-containers backend) | `docs/adr/ADR-006-container-runtime.md` |
| Lab host | `nixosConfigurations.vm-lab` / `.#vm-lab-toplevel` | M6 |
| Data root | `/var/lib/sovereign-home/lab/{data,backup}` | synthetic only |
| Health CLI | `sovereign-svc-health` | honest active/inactive |

## Catalog

| Service | Purpose | Host | Port | Scope | Storage | Backup | Update | Status |
|---------|---------|------|------|-------|---------|--------|--------|--------|
| Nextcloud | Family files | vm-lab → M7 | TBD | private | `${data}/nextcloud` | `${backup}/` | pinned official | NOT STARTED (M7) |
| Immich | Photos/videos | vm-lab → M7 | TBD | private | dedicated; never sole copy | M6 layout | pinned official | NOT STARTED (M7) |
| Jellyfin | Media | vm-lab → M7 | TBD | private | media volume | M6 layout | pinned official | NOT STARTED (M7) |
| Tailscale | Private net | vm-lab | — | overlay | — | — | nixpkgs pkg | IMPLEMENTED (client); auth BLOCKED without owner login |
| lab-demo | Fail-closed pattern | vm-lab | — | lab | needs `.ready` marker | — | n/a | IMPLEMENTED (M6) |

When adding a service, document runtime, version, credentials location (not secrets), health checks, restore, and removal. Use official upstream docs only — do not invent image names or keys.

## Fail-closed pattern (M7 reuse)

1. Put durable data under `/var/lib/sovereign-home/lab/data/<service>/`.
2. Gate the unit with `ConditionPathExists=` or `RequiresMountsFor=` so a missing mount/path **prevents start**.
3. Expose health via `sovereign-svc-health <unit>` (exit 1 if not active).
