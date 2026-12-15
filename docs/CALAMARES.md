# Calamares GUI install path

## Status

**NOT TESTED** — Calamares is present on Personal live ISOs (`installation-cd-graphical-calamares-plasma6.nix`). There is no evidence that a Calamares-driven install writes the Sovereign flake configuration (`#vm-dev` / `#vm-dev-x86_64`) onto the target disk.

Supported path today: `sovereign-install` (see `docs/INSTALL.md`, `tests/evidence/M11A-uefi-install-smoke.md`).

## Human validation procedure

1. Boot Personal live ISO on disposable VM or authorized physical disk.
2. Run Calamares to completion with default partitioning on a **blank** disk.
3. Remove media; reboot.
4. Check: hostname, `/etc/NIXOS`, Plasma personalization, `sovereign-identity` / workspaces.
5. Record pass/fail in `tests/evidence/M11A-calamares-install.md` with ISO SHA, revision, date, limitations.

Until that evidence exists, do not claim GUI installability.
