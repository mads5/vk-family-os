# Hardware Compatibility

## Development host (not a product target)

- Model: MacBook Air (Mac17,4)
- SoC: Apple M5 (10 CPU / 10 GPU cores)
- RAM: 16 GB
- Display: Apple M5 integrated
- Virtualization: OrbStack (Linux aarch64 guests)

## Support categories (M11+)

| Category | Scope | Status |
|----------|-------|--------|
| PRIMARY | Generic x86_64 UEFI PC/laptop | Target; install NOT VERIFIED |
| SECONDARY | x86_64 mini-PC / home server | NOT STARTED |
| VIRTUAL aarch64 | QEMU HVF | Live E2 + CLI install E3 |
| VIRTUAL x86_64 | QEMU TCG | Live BIOS E2; UEFI install NOT VERIFIED |
| DEVICE-SPECIFIC ARM | Boards / Apple Silicon native Linux | UNSUPPORTED as product target |
| Dev host | MacBook Air M5 macOS | Not a product install target |

## Provisional machine profiles

| Profile | Arch | Status |
|---------|------|--------|
| vm-dev | aarch64-linux | Design / VM verified |
| vm-dev-x86_64 | x86_64-linux | Flake install target (M11A); physical NOT STARTED |
| family-laptop | UNKNOWN | UNVERIFIED |
| home-server | UNKNOWN | UNVERIFIED |

Do not claim physical hardware support from VM tests. See `docs/DEPLOYMENT_GAP_AUDIT.md`.
