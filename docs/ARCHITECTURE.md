# Architecture

## Planes (logical)

1. **Experience** — native desktop (Plasma), workspaces, launchers. Native DE remains usable if custom UI fails.
2. **Capability** — Nextcloud, Immich, Jellyfin, Tailscale, AI, Lab, Kernel Lab (independent providers).
3. **Foundation** — NixOS, upstream kernel, storage, networking, updates, recovery.

## Independence rules

- Desktop works without home server.
- Home server works without desktop.
- Clients may talk to providers directly.
- AI/custom UI failure must not block ordinary computing.
- Experiments must not destabilize production by default.

## Foundation

See `docs/adr/ADR-001-base-os.md`. NixOS flake monorepo; same foundation for desktop and server unless evidence forces a split.

## Profiles

Composable NixOS modules under `modules/` and `modules/profiles/`:
`personal`, `family`, `ai` (M8 Ollama lab), `explore` meta (M9: `developer` / `astronomy` / `science` / `pkm` / `learning`), `server`, `experimental` (populated progressively). Personal imports `explore`; family does not.

M2 experience helpers live under `modules/experience/` (workspace dirs + desktop entries). Prefer XDG/Plasma upstream mechanisms; no custom desktop shell.

## Desktop apps (M21)

Plasma desktops enable **Flatpak + Flathub** and **Discover** as the family app store (ADR-009). Core productivity and household apps (LibreOffice, VSCodium, Thunderbird, VLC, Element, KeePassXC, maps, camera, printing, …) are preinstalled from nixpkgs; **games are not**. Local AI (Ollama) is on every desktop (SPEC-M22); OpenClaw is optional upstream install (`docs/AI.md`).

## Kernel

Production: distribution kernel, **zero** patches (`ADR-003`).
Experiments: Kernel Lab (M5) in isolated VMs.

## Capability registry (M3)

Lightweight JSON manifests + `sovereign-cap` CLI (`modules/capabilities/`). Integration level 0 = direct desktop/exec launch. No provider framework until real shared requirements appear. Manifests cannot embed shell.

## Home services (M6–M7 / M13)

Podman on disposable **`vm-lab`** (ADR-006) and persistent **`vm-server`** (ADR-008). Lab data: `/var/lib/sovereign-home/lab/`; server data: `/var/lib/sovereign-home/server/`. Fail-closed via systemd `.ready` markers. Health: `sovereign-svc-health`. No Kubernetes. Personal desktop profiles do not import lab/server infra.

## First boot / access (M12 / M14 / M16)

- `sovereign.firstBoot` — durable machine identity JSON.
- `sovereign.tailscale` — Tailscale client; auth out-of-band.
- `sovereign.remoteDesktop` — xrdp (default) or KRdp-attended; firewall closed by default.

## Local AI (M8)

Ollama via NixOS `services.ollama` on **every desktop** (`personal` + `family`; ADR-007 amended SPEC-M22). Localhost only. Optional dedicated **`vm-ai`** for heavier experiments. Model pulls are manual; weights often open-weight ≠ OSI (see `docs/AI.md`). OpenClaw is optional upstream install on desktop (not packaged yet).

## Family-ready (M10)

`vm-family` is the non-technical desktop: workspaces + Gwenview/Elisa/Okular + offline Help guide. Generation retention + documented trusted-tech recovery (`docs/FAMILY.md`, `docs/RECOVERY.md`). No auto-upgrade. Lab/AI/cloud remain separate machines.
