# Android & iOS connectivity (M15 clients)

## Prerequisites

1. Sovereign Home Server running with services enabled (`.ready` markers).
2. Tailscale installed on phone and enrolled to the **same** tailnet (`docs/CONNECTIVITY.md`).
3. Auth completed by owner (human step).

## Nextcloud

- App: official Nextcloud (F-Droid / Play / App Store).
- Server: `http://<magicdns>:8080` (or HTTPS when terminated).
- Create a dedicated non-admin account for phones when possible.

## Immich

- App: official Immich.
- Server: `http://<magicdns>:2283`.
- Photos must never use Immich as the sole copy (REQ-IMMICH).

## Jellyfin

- App: official Jellyfin.
- Server: `http://<magicdns>:8096`.

## Status

Client workflow documentation: **IMPLEMENTED**.  
End-to-end phone→tailnet→service verification: **BLOCKED** until Tailscale auth + physical/device test.
