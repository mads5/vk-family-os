# Release artifacts

## sovereign-home-m1-aarch64.iso

| Field | Value |
|-------|-------|
| SHA256 | `cf6d84ee631d9233095ecf81b48e02b30dd2b66b1390d415c8a45d6bb5b5155d` |
| Arch | aarch64-linux |
| nixpkgs | nixos-26.11 |
| Built | 2026-12-15 (M3 capability registry; `releases/build-iso-m3.log`) |
| Boot | GUI VERIFIED + M3 guest smoke VERIFIED |

## sovereign-home-m1-x86_64.iso

| Field | Value |
|-------|-------|
| SHA256 | `4cb4f8904bdff80af30d41f9948c16360c5948a64e5ec97fbfeb937dd50a6497` |
| Arch | x86_64-linux |
| nixpkgs | nixos-26.11 |
| Boot | VERIFIED (QEMU TCG BIOS on Apple Silicon; `tests/evidence/M1-x86_64-boot-smoke.md`) |

Rebuild:

```bash
./scripts/build-iso.sh          # aarch64
# x86_64: docker --platform linux/amd64 ... build .#packages.x86_64-linux.vm-dev-iso
```
