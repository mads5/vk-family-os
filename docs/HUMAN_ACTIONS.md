# Unavoidable human actions (M11–M16)

Agents completed all work that can be verified in disposable VMs without credentials or physical disk destruction. Complete these items to close remaining acceptance criteria.

1. **Physical install (M11B)** — Authorize a disposable disk/USB; follow `docs/PHYSICAL_VALIDATION.md`; update `docs/HARDWARE.md` with a VERIFIED row.
2. **Calamares GUI (M11A)** — Run `docs/CALAMARES.md` procedure; file evidence or keep NOT TESTED.
3. **x86_64 UEFI install** — On an x86 host or long TCG run: `ARCH=x86_64 ./scripts/qemu-uefi-install-smoke.sh` after rebuilding x86 ISO with flake-bundle.
4. **Tailscale auth (M14)** — `sudo tailscale up` (or auth key file outside git); confirm `tailscale status` from an independent client.
5. **Phone clients (M15)** — Install Nextcloud/Immich/Jellyfin apps; reach server via MagicDNS; record evidence.
6. **Remote desktop interactive (M16)** — From a second device over Tailscale: `freerdp /v:<host> /u:owner` against a system with `sovereign.remoteDesktop.enable = true`.
7. **Family passwords** — Rotate disposable lab credentials before any real household use.
8. **Secure Boot policy** — Decide enable/disable per machine; never force-disable without approval.

Do not mark these VERIFIED until real evidence exists.
