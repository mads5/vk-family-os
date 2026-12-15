# ADR-001: Base OS = NixOS

## Status

Accepted (2026-12-15) — provisional pending first successful boot evidence.

## Decision

Use **NixOS** (flake-locked nixpkgs) as the foundation for the personalized family OS.

## Why

- Declarative, rebuildable machine state from git (REQ-REPRO, REQ-OS-BOOT).
- Generations provide update rollback (REQ-UPDATES).
- Composable modules map cleanly to profiles (REQ-PROFILES).
- Same language for desktop + server reduces maintenance split.
- Installation artifacts via upstream `system.build.images` / `nixos-rebuild build-image` (NixOS 25.05+).

## Alternatives considered

| Option | Pros | Cons |
|--------|------|------|
| Fedora Atomic / bootc | Strong desktop polish, Flatpak | Weaker unified declarative home-server story |
| Debian / Ubuntu | Familiar, huge packages | Weaker atomic rollback without extra tooling |
| openSUSE MicroOS | Immutable server | Weaker family desktop story |
| Custom LFS/Yocto | Full control | Unmaintainable security/update burden |

## Trade-offs

- Nix learning curve and eval complexity.
- Some desktop “just works” edges may lag Fedora.
- Large store during builds (disk/RAM pressure on OrbStack).

## Reconsider when

- M1 artifact/boot blocked >2 weeks with no path, **or**
- Family usability gate fails with measured evidence favoring Atomic/bootc.

## Reversibility

High at M0–M1 (config-only). Decreases after family data migration.
