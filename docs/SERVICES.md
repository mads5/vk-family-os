# Service Catalog

Home-cloud path: **M6** infra + **M7** providers on `vm-lab`. Desktop stays independent.

## Runtime

| Choice | Value | ADR / SPEC |
|--------|-------|------------|
| Containers | Podman + `virtualisation.oci-containers` | ADR-006 |
| Lab host | `.#vm-lab-toplevel` | SPEC-M6, SPEC-M7 |
| Data root | `/var/lib/sovereign-home/lab/{data,backup,secrets}` | synthetic only |
| Health CLI | `sovereign-svc-health` | honest active/inactive |
| Bind | container ports on guest `0.0.0.0` (firewall/Tailscale for privacy; QEMU hostfwd for lab smoke) | lab |

## Catalog

| Service | Purpose | Host | Port | Image (upstream) | Storage | Status |
|---------|---------|------|------|------------------|---------|--------|
| Nextcloud | Family files | vm-lab | 127.0.0.1:8080 | `docker.io/library/nextcloud:apache` ([Hub](https://hub.docker.com/_/nextcloud/)) | `data/nextcloud` | IMPLEMENTED (lab; gated) |
| Immich | Photos/videos | vm-lab | 127.0.0.1:2283 | `ghcr.io/immich-app/immich-server:v3` + ML/DB/Valkey from [Immich compose](https://docs.immich.app/install/docker-compose/) | `data/immich/*` | IMPLEMENTED (lab; gated) |
| Jellyfin | Media | vm-lab | 127.0.0.1:8096 | `docker.io/jellyfin/jellyfin:latest` ([docs](https://jellyfin.org/docs/general/installation/container/)) | `data/jellyfin/*` | IMPLEMENTED (lab; gated) |
| Tailscale | Private net | vm-lab | — | nixpkgs | — | client on; auth out-of-band |
| lab-demo | Fail-closed pattern | vm-lab | — | n/a | `.ready` | M6 |

## Enable (fail-closed)

```bash
touch /var/lib/sovereign-home/lab/data/nextcloud/.ready
touch /var/lib/sovereign-home/lab/data/jellyfin/.ready
touch /var/lib/sovereign-home/lab/data/immich/.ready
systemctl start podman-nextcloud podman-jellyfin podman-immich-server
sovereign-svc-health nextcloud
```

Without the `.ready` marker, systemd `ConditionPathExists` keeps the unit from starting.

Secrets for Immich live in `/var/lib/sovereign-home/lab/secrets/immich.env` (created on first boot; **not in git**).

## Immich note

Immich must never be the sole copy of family photos (REQ-IMMICH). Lab uses synthetic data only.
