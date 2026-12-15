# Release artifacts

## sovereign-home-m1-aarch64.iso

| Field | Value |
|-------|-------|
| SHA256 | `6dc9b46a9721fe022bc6f0ec33ed72dd301225170f858fdd85046bf02739a276` |
| Arch | aarch64-linux |
| nixpkgs | nixos-26.11 |
| Boot | QEMU serial + Plasma Wayland smoke VERIFIED |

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
