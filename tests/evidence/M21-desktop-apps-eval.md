# M21 desktop apps — eval evidence

## Result

**VERIFIED** (eval / toplevel closure) for Flatpak enablement, preinstalled productivity + household apps, and OpenClaw lab-only docs. Discover GUI / Flathub install E2E **NOT TESTED**.

## Fields

| Field | Value |
|-------|--------|
| Revision | working tree (post-M21 household essentials) |
| Date (UTC) | 2026-12-16 |
| Env | Docker `nixos/nix` on macOS host; `nix build .#vm-dev-toplevel .#vm-family-toplevel .#vm-ai-toplevel --option sandbox false` |
| Test id | M21-desktop-apps-eval |
| Deps | ADR-009, SPEC-M21, `modules/apps/flatpak-discover.nix`, `modules/apps/household-essentials.nix` |

## Checks

| Check | Result |
|-------|--------|
| `services.flatpak.enable` on `#vm-dev` / `#vm-family` | true |
| `services.printing.enable` on `#vm-dev` | true |
| Closure bins: firefox, soffice, codium, thunderbird, vlc, element-desktop, keepassxc, flatpak | present |
| Organic Maps | `OMaps` + `app.organicmaps.desktop.desktop` present |
| Kamoso / Jitsi launcher desktop | present |
| `#vm-ai` `/etc/sovereign-home/ai-README.txt` documents OpenClaw lab-only | present |
| OpenClaw packaged on desktop | no |

## Limitations

- No QEMU GUI smoke of Discover, Flatpak install, or app launches
- Jitsi Meet is a Firefox desktop launcher (not `jitsi-meet-electron`; that package pulls EOL Electron)
- Games intentionally not preinstalled
- ISO rebuild required before live media picks up these packages

## Outputs

- `result-m21-essentials` → `#vm-dev-toplevel`
- `result-m21-essentials-1` → `#vm-family-toplevel`
- `result-m21-ai` → `#vm-ai-toplevel`
