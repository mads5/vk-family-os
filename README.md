# Sovereign Home

**Install it. Boot it. Use it. Connect to it. Recover it.**

A personalized, independently deployable **family Linux OS** — not a web portal, not a Compose stack, not a kernel fork.

Temporary name: `sovereign-home`. Branding deferred.

| | |
|---|---|
| **Foundation** | [NixOS](docs/adr/ADR-001-base-os.md) flake monorepo (`nixos-26.11`) |
| **Desktop** | [KDE Plasma](docs/adr/ADR-002-desktop.md) on Wayland |
| **Kernel** | Upstream NixOS kernel — **zero** production patches ([ADR-003](docs/adr/ADR-003-kernel.md)) |
| **Services** | Podman lab host for Nextcloud / Immich / Jellyfin |
| **AI** | Local Ollama lab (runtime up; model inference still coming) |
| **Status** | M0–M10 eval path complete · **active: M11A** installable OS |

---

## Why this exists

Most “home cloud” projects stop at containers. Sovereign Home is the **operating system** underneath: a rebuildable NixOS product you can install on a machine, personalize, and grow into a private family stack — with honest evidence at every step.

**Independence rules** (see [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md)):

- Desktop works without the home server
- Home server works without the desktop
- Phones/tablets talk to providers directly (when remote access lands)
- AI or custom UI failure must never block ordinary computing
- Experiments stay out of production by default

---

## What’s working today

Verified in declared VM / lab environments. Honest evidence lives in [`docs/BUILD_STATUS.md`](docs/BUILD_STATUS.md) and [`tests/evidence/`](tests/evidence/). Lab achievements are **not** a shippable install product yet — see the [deployment gap audit](docs/DEPLOYMENT_GAP_AUDIT.md).

| Milestone | What you get | Evidence level |
|-----------|--------------|----------------|
| **M1** Bootable OS | Live Plasma ISO (aarch64 + x86_64); CLI flake install persistence on aarch64 QEMU | Live boot · installed disk (CLI) |
| **M2** Native experience | Personal + family Plasma workspaces, Places, Wayland apps | Live / eval |
| **M3** Capability registry | Lightweight manifests + `sovereign-cap` CLI | Live ISO |
| **M4** Open Source Lab | Isolated lab machine for exploring OSS safely | Runtime |
| **M5** Kernel Lab | Isolated kernel experiments; production patches still **0** | Runtime |
| **M6** Private infra | Podman lab host, fail-closed storage gates | Lab |
| **M7** Family services | Nextcloud · Immich · Jellyfin (synthetic data) | Lab HTTP |
| **M8** Local AI | Ollama service up (no model pull yet) | Runtime |
| **M9** Explore / dev | Astronomy, science, developer, knowledge, learning seeds | Eval |
| **M10** Family-ready | Non-technical desktop profile + recovery docs | Eval / docs |
| **M11A** *(in progress)* | Flake install helper on ISO · `#vm-dev-x86_64` Personal target | Scaffolding |

### Editions (composable profiles)

| Edition | Role |
|---------|------|
| **Personal** | Owner desktop — Plasma + explore/dev profiles |
| **Family** | Simplified non-technical desktop |
| **Server** | Home services host (lab today → persistent server in M13) |

---

## Coming soon (V2 roadmap)

The next wave turns the lab prototype into an **installable, multi-device personal OS**. Ordered work from the V2 epic:

### Install & ship

| ID | Goal |
|----|------|
| **M11A** *(active)* | Real install persistence — Personal edition survives media removal (scripted flake path first; Calamares labeled separately); x86_64 UEFI QEMU smoke |
| **M11B** | Physical laptop/PC pilot + honest hardware matrix |
| **M11C** | Downloadable release artifacts, checksums, USB install docs (macOS / Windows / Linux) |

### First boot & identity

| ID | Goal |
|----|------|
| **M12** | First-boot flow, unique machine identity, profile selection, installed-system update & rollback |

### Home server & access from any device

| ID | Goal |
|----|------|
| **M13** | Persistent Sovereign Home Server (not a renamed lab VM) — storage, reboot survival, Nextcloud / Immich / Jellyfin |
| **M14** | Tailscale enrollment, private endpoints, HTTPS, device revoke; independent client on another network |
| **M15** | Real phone / tablet client workflows for family services |
| **M16** | Optional remote desktop (attended vs unattended — decision pending) |

### Depth & production

| ID | Goal |
|----|------|
| **M17** | Real local AI — model pull + actual inference response |
| **M18** | Installed Personal Edition gets Lab, astronomy, and developer entry points |
| **M19** | Real backups and restore tests (including server-loss) |
| **M20** | Production release classification |

**Deferred until install + access work:** family document archives, home automation, extra knowledge/learning tools, Paperless-ngx, Home Assistant.

> We will **not** claim “installable on any laptop” or “accessible from any device” until the matching evidence exists.

---

## Quick start (Linux builder)

Requires **aarch64** or **x86_64** Linux with Nix + flakes enabled.

```bash
# Evaluate / build system closures
nix build .#vm-dev-toplevel          # Personal (aarch64)
nix build .#vm-dev-x86_64            # Personal install target (x86_64) — M11A

# Live ISOs (when images are available on the builder)
nix build .#vm-dev-iso               # aarch64 graphical live
nix build .#vm-dev-iso-x86_64        # x86_64 graphical live
```

Other configs: `vm-family`, `vm-lab`, `vm-oslab`, `vm-klab`, `vm-ai` (+ matching `*-iso` where defined).

Status and verified commands: [`docs/ENVIRONMENT.md`](docs/ENVIRONMENT.md) · [`docs/BUILD_STATUS.md`](docs/BUILD_STATUS.md).

### Lab VM login (disposable only)

| | |
|---|---|
| User | `owner` |
| Password | `sovereign-dev` |

**Not for family machines.** Rotate before any real deployment.

---

## Repository map

```
sovereign-home/
├── flake.nix              # NixOS configurations & packages
├── machines/              # Per-machine module entrypoints (vm-dev, lab, AI, …)
├── modules/               # Base, Plasma, profiles, capabilities, installer, services
├── users/                 # Synthetic owner account (lab only)
├── specs/                 # One active SPEC per task wave
├── docs/                  # Requirements, ADRs, architecture, status, recovery
├── scripts/               # Build & QEMU smoke helpers
└── tests/evidence/        # VERIFIED / PARTIAL evidence records
```

### Documentation

| Doc | Purpose |
|-----|---------|
| [`docs/REQUIREMENTS.md`](docs/REQUIREMENTS.md) | Stable requirement IDs (never silently drop) |
| [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) | Planes, profiles, independence rules |
| [`docs/BUILD_STATUS.md`](docs/BUILD_STATUS.md) | Honest evidence statuses |
| [`docs/DEPLOYMENT_GAP_AUDIT.md`](docs/DEPLOYMENT_GAP_AUDIT.md) | V2 gap map — live vs installed vs physical |
| [`docs/HARDWARE.md`](docs/HARDWARE.md) | Provisional support categories |
| [`docs/FAMILY.md`](docs/FAMILY.md) / [`docs/RECOVERY.md`](docs/RECOVERY.md) | Family UX & recovery notes |
| [`docs/adr/`](docs/adr/) | Architecture Decision Records |

### Active work

- Spec: [`specs/SPEC-M11A-installable-os.md`](specs/SPEC-M11A-installable-os.md)
- Installer helper: `modules/installer/flake-bundle.nix` → `sovereign-install` on live ISOs
- Agent notes: [`AGENTS.md`](AGENTS.md)

---

## Design principles

1. **Upstream-first** — prefer upstream feature → config → extension → small integration → custom → fork (last)
2. **Evidence over narrative** — GREEN means VERIFIED with revision, env, test id, result, date, limitations
3. **Safety before polish** — no secrets in git; synthetic data only; destructive host ops need explicit approval
4. **Zero production kernel patches** — Kernel Lab is isolated

---

## What this is *not*

- A substitute web portal or Docker Compose “home cloud”
- A claimed universal installer (M11A–M11C are the path there)
- Production-ready remote access or backup restore (M14 / M19)
- Family hardware inferred from a macOS development host

---

## License & contribution

Private family product under active construction. Coordinate before physical installs, USB writes, Tailscale enrollment, or publishing release ISOs.

---

*Built on NixOS · Plasma · upstream Linux · Podman · honest evidence.*
