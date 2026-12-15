# First-boot setup (M12)

## What happens automatically

On Personal, Family, and Server editions with `sovereign.firstBoot.enable`:

1. `sovereign-first-boot.service` runs once.
2. Writes `/etc/sovereign-home/machine-identity.json` (machine-id, hostname, edition, profile, timestamp).
3. Creates `/var/lib/sovereign-home/first-boot/completed`.

Inspect:

```bash
sovereign-identity
cat /etc/sovereign-home/FIRST-BOOT.txt
```

## Owner checklist

1. Confirm login works (SSH key or console).
2. Rotate any disposable lab passwords before family use.
3. Optional Tailscale: `sudo tailscale up --ssh` (see `docs/CONNECTIVITY.md`).
4. Optional remote desktop: enable `sovereign.remoteDesktop` in flake or use KRdp UI (`docs/REMOTE_DESKTOP.md`).
5. Server only: create service `.ready` markers under `/var/lib/sovereign-home/server/data/...` after storage is ready.

## Device onboarding

- Desktop: Kickoff → Sovereign workspaces.
- Phone/tablet: Tailscale app + service URLs (`docs/CONNECTIVITY.md`, `docs/MOBILE.md`).
- Independent laptop: Tailscale + browser / freerdp.
