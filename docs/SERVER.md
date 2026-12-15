# Sovereign Home Server (M13)

## What it is

Independently deployable **Server edition** (`nixosConfigurations.vm-server`):

- Headless (no Plasma).
- Podman + Nextcloud / Immich / Jellyfin (same providers as lab).
- Data root: `/var/lib/sovereign-home/server` (not the disposable lab path).
- Tailscale client module enabled (auth out-of-band).
- First-boot identity (edition=`server`).

Lab ISO (`vm-lab`) remains the disposable experiment host. Server is the persistent product target.

## Deploy

### From Server live ISO

```bash
# partition + mount as in docs/INSTALL.md
sudo SOVEREIGN_FLAKE_ATTR=vm-server sovereign-install /mnt
```

### From Personal live ISO

Same command with `SOVEREIGN_FLAKE_ATTR=vm-server` if flake-bundle is present.

### Eval / rebuild

```bash
nix build .#vm-server-toplevel
nix build .#vm-server-iso
```

## Enable services (fail-closed)

```bash
sudo touch /var/lib/sovereign-home/server/data/.ready
sudo touch /var/lib/sovereign-home/server/data/nextcloud/.ready
sudo touch /var/lib/sovereign-home/server/data/jellyfin/.ready
sudo touch /var/lib/sovereign-home/server/data/immich/.ready
sudo systemctl start podman-nextcloud podman-jellyfin podman-immich-server
sovereign-svc-health nextcloud
```

Ports (guest): Nextcloud `:8080`, Immich `:2283`, Jellyfin `:8096`.

## Persistence expectation

Service data and Podman volumes must live on the installed root (or dedicated data disk), survive reboot, and not depend on live ISO tmpfs. See M13/M15 evidence when present.
