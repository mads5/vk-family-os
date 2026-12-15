# Hardware Compatibility

## Development host (not a product target)

- Model: MacBook Air (Mac17,4)
- SoC: Apple M5 (10 CPU / 10 GPU cores)
- RAM: 16 GB
- Display: Apple M5 integrated
- Virtualization: OrbStack / QEMU HVF (Linux aarch64 guests)

## Support categories (M11B)

| Category | Scope | Status | Evidence |
|----------|-------|--------|----------|
| PRIMARY | Generic x86_64 UEFI PC/laptop | Target; physical NOT VERIFIED | `docs/PHYSICAL_VALIDATION.md` |
| SECONDARY | x86_64 mini-PC / home server | NOT VERIFIED | procedure ready |
| VIRTUAL aarch64 | QEMU HVF UEFI | Live E2 + install E3 (`sovereign-install`) | `tests/evidence/M11A-uefi-install-smoke.md` |
| VIRTUAL x86_64 | QEMU TCG | Live BIOS E2; UEFI install NOT VERIFIED | `tests/evidence/M1-x86_64-boot-smoke.md` |
| DEVICE-SPECIFIC ARM | Boards / Apple Silicon native Linux | UNSUPPORTED as product target | — |
| Dev host | MacBook Air M5 macOS | Not a product install target | — |

## Provisional machine profiles

| Profile | Arch | Status |
|---------|------|--------|
| vm-dev | aarch64-linux | VM install VERIFIED (M11A) |
| vm-dev-x86_64 | x86_64-linux | Flake eval VERIFIED; physical NOT STARTED |
| vm-server | aarch64-linux | Server edition config (M13) |
| family-laptop | UNKNOWN | UNVERIFIED — use PHYSICAL_VALIDATION checklist |
| home-server | UNKNOWN | UNVERIFIED — use PHYSICAL_VALIDATION checklist |

Do not claim physical hardware support from VM tests. See `docs/DEPLOYMENT_GAP_AUDIT.md` and `docs/PHYSICAL_VALIDATION.md`.
