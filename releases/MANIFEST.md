# Release artifacts

## sovereign-home-m1-aarch64.iso

| Field | Value |
|-------|-------|
| SHA256 | `e615fa675ef8c5b446a98dee45af79af507d7aeab279b9670e651c0080e89cbf` |
| Arch | aarch64-linux |
| nixpkgs | nixos-26.11 |
| Built | 2026-12-15 (M2 workspace modules included; `releases/build-iso-m2.log`) |
| Boot | Prior M1 smoke VERIFIED on previous hash; re-smoke pending for M2 |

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
