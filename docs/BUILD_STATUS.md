# Build Status

Updated: 2026-12-15

| Component | Status | Evidence |
|-----------|--------|----------|
| Repository scaffolding | IMPLEMENTED | `/Users/veerkalantri/src/sovereign-home` |
| Requirements register | IMPLEMENTED | `docs/REQUIREMENTS.md` |
| Foundation = NixOS | DESIGN ADDRESSED | `docs/adr/ADR-001-base-os.md` |
| Flake + Plasma modules | IMPLEMENTED | `flake.nix`, `modules/` |
| nixpkgs channel | **nixos-26.11** | `flake.lock` |
| ISO artifact aarch64 | VERIFIED | `releases/sovereign-home-m1-aarch64.iso` + `.sha256` |
| QEMU serial boot + login | VERIFIED | `tests/evidence/M1-2026-12-15-iso-boot-26.11.md` |
| Plasma GUI / Firefox / Dolphin | NOT VERIFIED | Needs graphical QEMU/UTM session |
| Reboot persistence | NOT VERIFIED | Live ISO only so far |
| Physical hardware | NOT APPLICABLE | Unknown family devices |

## M1 acceptance (honest)

| Criterion | Status |
|-----------|--------|
| Flake evaluates | VERIFIED |
| Install artifact + checksum | VERIFIED |
| Boots to login | VERIFIED (serial) |
| Plasma session | NOT VERIFIED |
| Browser / terminal / files GUI | NOT VERIFIED |
| Networking up | VERIFIED (NM reached; serial smoke) |
| Reboot persistence | NOT VERIFIED |
| Supported nixpkgs channel | VERIFIED (26.11 Zokor) |

## Next smallest actions

1. Graphical boot test (virtio-gpu / UTM) for Plasma + Firefox + Dolphin.
2. Add `x86_64-linux` ISO output when a builder is available.
3. Do **not** start Nextcloud/Immich until GUI smoke passes or is explicitly deferred with approval.
