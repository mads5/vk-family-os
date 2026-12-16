# ADR-009: Flatpak + Plasma Discover for user apps

## Status

Accepted (2026-12-16)

## Decision

Desktop editions (personal / family Plasma) enable **Flatpak** with the **Flathub** remote and rely on **Plasma Discover** as the family-facing “Linux app store.” System identity, profiles, and core apps remain **declarative Nix**. Complementary preinstalls (LibreOffice, VSCodium) come from **nixpkgs**, not Flatpak at image-build time.

## Why

- Upstream-first: NixOS `services.flatpak` + Plasma’s Flatpak Discover backend
- Family-friendly install UX without inventing a custom store
- Keeps the OS rebuildable (REQ-REPRO) while allowing optional user apps
- Avoids broken NixOS PackageKit as a Discover backend

## Alternatives considered

| Option | Why not (now) |
|--------|----------------|
| Nix-only (no store UI) | Weak family “install an app” story |
| Snap / AppImage store | Less aligned with Plasma/NixOS defaults |
| Bake Flatpak apps into ISO at build | Needs network in builders; slower/heavier artifacts |
| GNOME Software | Wrong DE for ADR-002 |

## Consequences

- Flathub is added at first boot/activation (`flatpak remote-add --if-not-exists`)
- Do **not** enable `services.packagekit` for Discover
- Flatpak apps are not bit-reproducible like the flake; document that limit
- OpenClaw and other agent runtimes stay on **AI lab** only (ADR-007), not Discover defaults on family

## Reconsideration triggers

- Discover Flatpak backend unusable on target arches with no upstream path
- Policy shift to forbid third-party remotes on family machines
