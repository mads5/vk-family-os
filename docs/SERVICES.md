# Service Catalog

Home-cloud path unlocked after M2 (owner request). Implement via **SPEC-M6** then **M7**. Nothing deployed yet.

| Service | Purpose | Host | Port | Scope | Storage | Backup | Update | Status |
|---------|---------|------|------|-------|---------|--------|--------|--------|
| Nextcloud | Family files | TBD (M7) | TBD | private | dedicated volume | M6 pattern | pinned | NOT STARTED |
| Immich | Photos/videos | TBD (M7) | TBD | private | dedicated volume; never sole copy | M6 pattern | pinned | NOT STARTED |
| Jellyfin | Media | TBD (M7) | TBD | private | media volume | M6 pattern | pinned | NOT STARTED |
| Tailscale | Private net | TBD (M6) | — | overlay | — | — | distro pkg | NOT STARTED |

When adding a service, document runtime, version, credentials location (not secrets), health checks, restore, and removal. Use official upstream docs only — do not invent image names or keys.
