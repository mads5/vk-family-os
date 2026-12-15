# Multi-device connectivity & Tailscale (M14)

## Model

Private overlay network via Tailscale. No public exposure of family services by default.

## Server / desktop enrollment

```bash
sudo tailscale up --ssh
tailscale status
tailscale ip -4
```

Optional auth key file (never commit):

```nix
sovereign.tailscale.authKeyFile = "/run/secrets/tailscale.authkey";
```

## Clients

| Client | Guide |
|--------|-------|
| Android / iOS | `docs/MOBILE.md` |
| Windows / macOS / Linux | Install Tailscale → join tailnet → browser to MagicDNS |

## Service URLs (after enrollment)

Replace host with MagicDNS or `100.x.y.z`:

- Nextcloud: `http://<host>:8080`
- Immich: `http://<host>:2283`
- Jellyfin: `http://<host>:8096`

Prefer HTTPS termination later (M14+/M18); lab/server currently bind HTTP on the guest for LAN/tailnet.

## Verification status

| Check | Status |
|-------|--------|
| `tailscaled` enabled in config | IMPLEMENTED |
| Authenticated join + independent client HTTP | **BLOCKED** (needs owner Tailscale account) |
| Unauthorized device denied | Requires tailnet ACL test after auth |

## Revoke

Remove device in Tailscale admin console; confirm `tailscale status` no longer lists it.
