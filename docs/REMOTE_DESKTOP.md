# Remote desktop (M16)

## Backends

| Backend | Use | Notes |
|---------|-----|-------|
| `xrdp` + `startplasma-x11` | Unattended-capable | Default when `sovereign.remoteDesktop.enable = true` |
| KRdp (Wayland) | Attended session | Package via `backend = "krdp-attended"`; requires logged-in Plasma |

## Enable (flake)

```nix
sovereign.remoteDesktop.enable = true;
sovereign.remoteDesktop.backend = "xrdp";
sovereign.remoteDesktop.openFirewall = false; # prefer Tailscale only
```

Eval target: `#vm-dev-rdp`.

## Connect

1. Enroll Tailscale on host and client.
2. `freerdp /v:<100.x.or.magicdns> /u:owner`
3. Do **not** port-forward RDP to the public Internet.

## Security

- Firewall open only if you intentionally set `openFirewall = true`.
- Rotate lab passwords.
- Prefer attended KRdp when a local user session should remain visible.
