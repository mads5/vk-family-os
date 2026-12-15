# Recovery

Independently usable offline. Does **not** depend on Cursor, local AI, Nextcloud, or a custom portal.

## Development host / images (M0–M1)

1. If the **development host** fails: clone this git repo on another machine; follow `docs/ENVIRONMENT.md` to recreate a Linux builder.
2. If a **VM image build** fails: keep prior artifact under `releases/` (when present); rebuild from flake lock.
3. If a **NixOS generation** fails after install: boot previous generation from bootloader menu.

## Lab infra (M6)

Lab host config: `nixosConfigurations.vm-lab` (headless; not the family desktop).

1. **Discard lab:** rebuild `.#vm-lab-toplevel` / reinstall; wipe `/var/lib/sovereign-home/lab/` on disposable disks only.
2. **Fail-closed demo:** without `/var/lib/sovereign-home/lab/data/.ready`, `sovereign-lab-demo.service` does not start — expected.
3. **Containers:** Podman; stopping containers must not affect Plasma on desktop machines (lab has no Plasma by design; personal profile does not import `lab-infra`).
4. **Tailscale:** client may be enabled; recovery of access requires owner re-auth (no keys in git). If Tailscale is unavailable, use SSH on the private lab network as documented in `docs/ENVIRONMENT.md`.
5. **Backup staging:** `/var/lib/sovereign-home/lab/backup/` is layout only — no family restore runbook yet.
6. **M7 providers:** stop with `systemctl stop podman-nextcloud podman-jellyfin podman-immich-server` (and related Immich units). Wipe lab data dirs only on disposable disks. Secrets under `…/lab/secrets/` are lab-only — never back them up into git.

## Family machine (M10)

Family desktop config: `nixosConfigurations.vm-family` (Plasma; not the lab host).

1. **Daily use without owner:** browser + local folders under `~/SovereignHome/`. Offline guide: `Help/FAMILY-HELP.txt` / `docs/FAMILY.md`.
2. **Bad update / broken boot:** reboot → systemd-boot/GRUB → select a previous NixOS generation (`configurationLimit` keeps several entries).
3. **Locked out / need admin:** lab disposable **root** password on `vm-family` (same hash family as owner lab account — rotate before real use). Family user is non-wheel by design.
4. **Rebuild:** from this git repo + flake lock, build `.#vm-family-toplevel` (or install media when provided). Does not require Cursor or AI.
5. **Cloud independence:** Nextcloud/Immich/Jellyfin live on `vm-lab`; family desktop must remain usable if lab is offline.

## Not yet available

- Family machine LUKS recovery keys
- Production Nextcloud/Immich/Jellyfin restore of real family data
- Family data migration
- Verified 30-day live soak with real households

Until restore is VERIFIED with real runbooks, do not store irreplaceable family data on experimental systems.
