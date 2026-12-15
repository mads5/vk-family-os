# Sovereign Home

Personalized, bootable family Linux OS platform (temporary name).

**Foundation:** NixOS (see `docs/adr/ADR-001-base-os.md`)  
**Desktop:** KDE Plasma (`ADR-002`)  
**Kernel:** upstream NixOS kernel, zero production patches (`ADR-003`)

## Milestones

- M1 — bootable personalized OS (VM scope complete): `specs/SPEC-M1-bootable-os.md`
- M2 — native personal + family experience: `specs/SPEC-M2-native-experience.md`
- M3 — capability registry: `specs/SPEC-M3-capability-registry.md`
- M6 — private infra: `specs/SPEC-M6-private-infra.md`
- M7 — family services: `specs/SPEC-M7-family-services.md` (Nextcloud lab live; Immich needs disk)
- **Active:** M4 Open Source Lab + M5 Kernel Lab: `specs/SPEC-M4-open-source-lab.md`, `specs/SPEC-M5-kernel-lab.md`

## Build (Linux builder)

```bash
# On aarch64 Linux with Nix + flakes:
nix build .#vm-dev-toplevel    # evaluate/build system closure
nix build .#vm-dev-qemu        # disk image (when images available)
nix build .#vm-dev-iso         # ISO (when images available)
```

## Lab VM login (disposable only)

- User: `owner`
- Password: `sovereign-dev`
- **Not for family machines.** Rotate before any real deployment.

## Documentation

Start at `docs/REQUIREMENTS.md`, `docs/BUILD_STATUS.md`, `docs/ENVIRONMENT.md`.
