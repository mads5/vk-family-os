# Physical hardware validation (M11B)

## Authorization

Physical disk wipe / USB write requires **explicit per-action human approval**. Agents must not repartition unknown disks.

## Checklist (human)

1. Record machine: vendor, model, CPU, firmware (UEFI/Secure Boot), disk size.
2. Build or download matching ISO; verify SHA-256 against `releases/*.sha256`.
3. Write USB on a confirmed device node.
4. Boot USB (UEFI). Note Secure Boot outcome (pass / fail / disabled with approval).
5. Install via `sovereign-install` onto disposable internal disk only.
6. Remove USB; reboot to installed system.
7. Capture: `uname -m`, `hostname`, `sovereign-identity`, dmesg errors, Wi-Fi/ethernet.
8. Update `docs/HARDWARE.md` matrix row: PRIMARY/SECONDARY + VERIFIED or FAILED with date.
9. File evidence under `tests/evidence/M11B-<machine>-install.md`.

## Current matrix

See `docs/HARDWARE.md`. No physical row is VERIFIED from agent work alone.
