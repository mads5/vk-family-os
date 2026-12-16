# Unavoidable human actions (M11–M16)

Agents completed all work that can be verified in disposable VMs without credentials or physical disk destruction. Complete these items to close remaining acceptance criteria.

1. **Physical install (M11B)** — Authorize a disposable disk/USB; follow `docs/PHYSICAL_VALIDATION.md`; update `docs/HARDWARE.md` with a VERIFIED row.
2. **Calamares GUI (M11A)** — Rebuild aarch64 ISO so `sovereign-calamares-bridge` is present; run `docs/CALAMARES.md` GUI procedure; file evidence or keep NOT TESTED. Presence probe: PARTIAL (`tests/evidence/M11A-calamares-probe.md`).
3. **x86_64 UEFI install** — VERIFIED in QEMU TCG (`tests/evidence/M11A-uefi-x86-install-smoke.md`). Optional: re-confirm on native x86 hardware.
4. **Tailscale auth (M14)** — `sudo tailscale up` (or auth key file outside git); confirm `tailscale status` from an independent client.
5. **Phone clients (M15)** — Install Nextcloud/Immich/Jellyfin apps; reach server via MagicDNS; record evidence.
6. **Remote desktop interactive (M16)** — From a GUI host or second device (prefer Tailscale): `freerdp /v:<host> /u:owner`. Lab headless retest remains PARTIAL (`tests/evidence/M16-rdp-smoke.md`).
7. **Lab credentials** — Plaintext lives only in `secrets/lab-password` or `VK_LAB_PASSWORD` (never git). Rebuild ISOs after hash rotation. Rotate again before any real household use.
8. **Secure Boot policy** — Decide enable/disable per machine; never force-disable without approval.

Do not mark these VERIFIED until real evidence exists.
