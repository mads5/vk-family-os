# SPEC-M21: Desktop app store + Office/IDE

## Specification ID

SPEC-M21-desktop-apps

## Original requirement IDs

REQ-APP-STORE, REQ-OFFICE, REQ-IDE, REQ-DESKTOP, REQ-FAMILY-UX, REQ-OWNER-UX, REQ-DEV, REQ-AI-LOCAL, REQ-OSS, REQ-INDEPENDENCE

## User outcome

Family and owner desktops ship LibreOffice and VSCodium out of the box, and can install more apps via Plasma Discover (Flatpak/Flathub). OpenClaw remains documented only on the isolated AI lab (`vm-ai`), not on personal/family.

## Scope

- Enable Flatpak + Flathub remote; Plasma Discover as store UI (ADR-009)
- Preinstall `libreoffice-fresh` + `vscodium` on Plasma desktops
- Household essentials (no games): Thunderbird, Merkuro, VLC, Element, Jitsi launcher, KeePassXC, Organic Maps, Kamoso, CUPS printing
- Capability seeds + Kickoff favorites for Office/IDE/Discover/mail/media where appropriate
- Document OpenClaw install path on `vm-ai` only (no package on desktop profiles)
- Eval smoke evidence for `#vm-dev` / `#vm-family` / `#vm-ai`

## Exclusions

- Auto-installing Flatpak apps into the ISO at build time
- Shipping OpenClaw binaries or API keys
- Enabling PackageKit on NixOS
- Putting OpenClaw on personal/family profiles
- Full Discover GUI / Flathub network install automation (human or later GUI smoke)

## Dependencies

- ADR-002 Plasma, ADR-007 AI lab, ADR-009 Flatpak+Discover
- M2 desktop profiles (`vm-dev`, `vm-family`)
- M8 `vm-ai`

## Acceptance

| Check | Evidence bar |
|-------|----------------|
| Flatpak enabled on desktop configs | Eval / closure |
| LibreOffice + VSCodium in desktop closure | Eval |
| Discover present when Flatpak enabled | Eval / package list |
| OpenClaw not in personal/family closure | Eval negatives |
| OpenClaw documented on AI lab | `docs/AI.md` + ai README |
| Discover GUI + Flatpak install | Human / later — not claimed VERIFIED here |

## Risks

- Flathub network required for store installs after first boot
- LibreOffice/VSCodium increase ISO/closure size
- OpenClaw upstream packaging may change; keep docs honest
