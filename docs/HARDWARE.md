# Hardware Compatibility

## Development host (not a product target)

- Model: MacBook Air (Mac17,4)
- SoC: Apple M5 (10 CPU / 10 GPU cores)
- RAM: 16 GB
- Display: Apple M5 integrated
- Virtualization: OrbStack (Linux aarch64 guests)

## Provisional product target

| Profile | Arch | Status |
|---------|------|--------|
| vm-dev | aarch64-linux | Design target for M1 |
| family-x86_64 | x86_64-linux | QEMU TCG boot VERIFIED (ISO); physical NOT STARTED |
| family-laptop | UNKNOWN | UNVERIFIED |
| home-server | UNKNOWN | UNVERIFIED |

Do not claim physical hardware support from VM tests.
