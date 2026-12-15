# Recovery (M0 stub)

Independently usable offline. Does **not** depend on Cursor, local AI, Nextcloud, or a custom portal.

## Current scope (M0–M1)

1. If the **development host** fails: clone this git repo on another machine; follow `docs/ENVIRONMENT.md` to recreate a Linux builder.
2. If a **VM image build** fails: keep prior artifact under `releases/` (when present); rebuild from flake lock.
3. If a **NixOS generation** fails after install: boot previous generation from bootloader menu (documented fully after first real install).

## Not yet available

- Family machine LUKS recovery keys
- Home-server restore runbooks
- Backup restore procedures

These appear at M6–M10. Until then, do not store irreplaceable family data on experimental systems.
