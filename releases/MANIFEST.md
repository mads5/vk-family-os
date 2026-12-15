# Release artifacts

## sovereign-home-m1-aarch64.iso (2026-12-15)

| Field | Value |
|-------|-------|
| File | `releases/sovereign-home-m1-aarch64.iso` (gitignored; rebuild from flake) |
| Size | ~3.1 GiB |
| SHA256 | `6dc9b46a9721fe022bc6f0ec33ed72dd301225170f858fdd85046bf02739a276` |
| Arch | aarch64-linux |
| Flake attr | `.#vm-dev-iso` |
| nixpkgs | `nixos-26.11` @ `58ac2f0e900fb9d4929b18f4e4c5864aeabeb978` |
| Boot smoke | QEMU serial: NixOS 26.11 (Zokor) → `nixos@sovereign-live` shell |
| Evidence | `tests/evidence/M1-2026-12-15-iso-boot-26.11.md` |

```bash
./scripts/build-iso.sh
```
