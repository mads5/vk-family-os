# Release artifacts

## sovereign-home-m1-aarch64.iso

| Field | Value |
|-------|-------|
| SHA256 | `d200f277cad2b82dd7fdb0deb523b160fd85afb48ffd4ba6458f0e1ef31cb832` |
| Arch | aarch64-linux |
| nixpkgs | nixos-26.11 |
| Built | 2026-12-15 (M2 Places/family; `releases/build-iso-m2b.log`) |
| Boot | GUI + M2 re-smoke in progress |

## sovereign-home-m1-x86_64.iso

| Field | Value |
|-------|-------|
| SHA256 | `4cb4f8904bdff80af30d41f9948c16360c5948a64e5ec97fbfeb937dd50a6497` |
| Arch | x86_64-linux |
| nixpkgs | nixos-26.11 |
| Boot | NOT VERIFIED (built under amd64 Docker emulation; no native x86 boot yet) |

Rebuild:

```bash
./scripts/build-iso.sh          # aarch64
# x86_64: docker --platform linux/amd64 ... build .#packages.x86_64-linux.vm-dev-iso
```
