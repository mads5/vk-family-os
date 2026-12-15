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
`personal`, `family`, `developer`, `ai`, `astronomy`, `server`, `experimental` (populated progressively).

M2 experience helpers live under `modules/experience/` (workspace dirs + desktop entries). Prefer XDG/Plasma upstream mechanisms; no custom desktop shell.

## Kernel

Production: distribution kernel, **zero** patches (`ADR-003`).
Experiments: Kernel Lab (M5) in isolated VMs.

## Capability registry (M3)

Lightweight JSON manifests + `sovereign-cap` CLI (`modules/capabilities/`). Integration level 0 = direct desktop/exec launch. No provider framework until real shared requirements appear. Manifests cannot embed shell.

## Home services (M6–M7)

Podman on disposable **`vm-lab`** (ADR-006). Data under `/var/lib/sovereign-home/lab/`; fail-closed via systemd conditions. Health: `sovereign-svc-health`. No Kubernetes. Personal desktop profiles do not import lab infra. M7 registers providers in the capability registry when they exist.
