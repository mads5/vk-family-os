<p align="center">
  <img src="branding/assets/logo-mark-256.png" alt="VK" width="128" height="128" />
</p>

<h1 align="center">VK OS</h1>

<p align="center">
  <strong>Private family OS</strong> — personalized Linux for the home<br/>
  Install it. Boot it. Use it. Connect to it. Recover it.
</p>

<p align="center">
  A personalized, independently deployable <strong>Linux operating system</strong> for your household —<br/>
  not a web portal, not a Docker Compose stack, not a kernel fork.
</p>

<p align="center">
  <a href="docs/BUILD_STATUS.md"><img src="https://img.shields.io/badge/status-lab_verified-2ea44f" alt="Status" /></a>
  <a href="docs/adr/ADR-001-base-os.md"><img src="https://img.shields.io/badge/base-NixOS_26.11-5277C3" alt="NixOS" /></a>
  <a href="docs/adr/ADR-002-desktop.md"><img src="https://img.shields.io/badge/desktop-KDE_Plasma-1D99F3" alt="Plasma" /></a>
  <a href="docs/adr/ADR-003-kernel.md"><img src="https://img.shields.io/badge/kernel_patches-0-111111" alt="Kernel" /></a>
  <img src="https://img.shields.io/badge/arches-aarch64_%7C_x86__64-informational" alt="Architectures" />
</p>

---

## Why VK

Most “home cloud” projects stop at containers. **VK OS** is the **operating system underneath**: a rebuildable private Linux OS you can install on a machine, personalize for your family, and grow into a private stack — with honest evidence at every step.

| Principle | What it means |
|-----------|----------------|
| **Real OS** | Bootable ISO → installed disk → Plasma desktop |
| **Family-first** | Personal, Family, and Server editions |
| **Private by design** | Prefer Tailscale; no public RDP by default |
| **Upstream-first** | NixOS + Plasma; **zero** production kernel patches |
| **Evidence over hype** | GREEN means VERIFIED with revision, env, and limitations |

**Independence rules** (see [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md)):

- Desktop works without the home server  
- Home server works without the desktop  
- AI or custom UI failure must never block ordinary computing  
- Experiments stay out of production by default  

> **Display name:** VK · **Repo / flake codename:** `sovereign-home` (paths and ISO filenames keep that name for now).

---

## What’s inside

| Layer | Choice |
|-------|--------|
| Foundation | VK OS product on a [NixOS](docs/adr/ADR-001-base-os.md) engine (flake monorepo) |
| Desktop | [KDE Plasma](docs/adr/ADR-002-desktop.md) on Wayland |
| Apps | Office, IDE, mail, chat, VLC, maps, passwords, printing; [Discover + Flatpak](docs/adr/ADR-009-flatpak-discover.md) for more (games not preinstalled) |
| Branding | Plymouth splash · SDDM login · Plasma wallpaper ([`branding/`](branding/)) |
| Kernel | Upstream NixOS kernel — **0** production patches ([ADR-003](docs/adr/ADR-003-kernel.md)) |
| Home services | Podman: Nextcloud · Immich · Jellyfin (Server / Lab editions) |
| Remote access | Tailscale module · optional xrdp |
| Local AI | Ollama lab (service up; model pull still coming) |

### Editions

| Edition | Flake | Who it’s for |
|---------|-------|----------------|
| **Personal** | `#vm-dev` / `#vm-dev-x86_64` | Owner desktop + explore/dev tools |
| **Family** | `#vm-family` | Simple non-technical Plasma desktop |
| **Server** | `#vm-server` | Headless Nextcloud / Immich / Jellyfin + Tailscale |

---

## Simple install guide

This is the **supported scripted path** (VERIFIED on aarch64 and x86_64 UEFI in QEMU). Use a **disposable disk** the first time — do not wipe family data.

### What you need

- A PC or VM with **UEFI** firmware  
- **40+ GB** free disk (more for Server + media)  
- Network for the first install (Nix store downloads)  
- A VK live ISO (build it, or use a release under `releases/` when you have one)

### 1. Get the live ISO

**Option A — you already have an ISO**

```text
releases/sovereign-home-m1-aarch64.iso   # Apple Silicon / aarch64
releases/sovereign-home-m1-x86_64.iso    # most PCs
```

Checksums: [`releases/MANIFEST.md`](releases/MANIFEST.md).

**Updates:** improvements pushed to GitHub `main` are the open-build channel — see [`docs/UPDATES.md`](docs/UPDATES.md) (`sudo vk-os-update` on installed systems).

**Option B — build on a Linux machine with Nix**

```bash
git clone https://github.com/mads5/vk-family-os.git
cd sovereign-home

# aarch64 live ISO
./scripts/build-iso.sh
# → releases/sovereign-home-m1-aarch64.iso

# x86_64 live ISO (from Apple Silicon: uses an amd64 Nix container)
./scripts/build-iso-x86_64.sh
# → releases/sovereign-home-m1-x86_64.iso
```

### 2. Boot the live environment

- **VM:** attach the ISO as a CD/DVD, boot in **UEFI** mode.  
- **USB (physical):** write the ISO to a spare stick, then boot from it.

```bash
# Destructive — confirm the device first (diskutil list / lsblk)
# sudo dd if=releases/sovereign-home-m1-x86_64.iso of=/dev/diskN bs=4m status=progress
```

Physical USB writes need **your** confirmation. Agents must never pick a disk for you.

### 3. Install to a clean disk

On the live system (as `owner` or `nixos` depending on the image):

```bash
# 1) Partition GPT: ESP (FAT32, label ESP) + root (ext4, label nixos)
# 2) Mount root → /mnt and ESP → /mnt/boot

sudo sovereign-install /mnt
```

That installs the **Personal** edition by default (`#vm-dev` or `#vm-dev-x86_64`). For Server:

```bash
sudo SOVEREIGN_FLAKE_ATTR=vm-server sovereign-install /mnt
```

### 4. Reboot without the ISO

Remove the USB/ISO, reboot, and log in as **`owner`**.

Lab passwords are **not stored in this repository**. For local VMs/smokes, set `VK_LAB_PASSWORD` or create `secrets/lab-password` (see [`secrets/README.md`](secrets/README.md)). Rotate before any real family machine.

### 5. First boot

On first boot VK writes a machine identity and finishes setup helpers. See [`docs/FIRST_BOOT.md`](docs/FIRST_BOOT.md).

```bash
cat /etc/sovereign-home/BRAND.txt
cat /etc/sovereign-home/FIRST-BOOT.txt   # when present
```

### Calamares (GUI installer)

The live ISO includes Calamares. The path that keeps the full VK flake after a GUI install is **not fully proven** yet — prefer `sovereign-install` for a reliable result. Details: [`docs/CALAMARES.md`](docs/CALAMARES.md).

### Full install docs

- [`docs/INSTALL.md`](docs/INSTALL.md) — editions, USB, scripted install  
- [`docs/HARDWARE.md`](docs/HARDWARE.md) · [`docs/PHYSICAL_VALIDATION.md`](docs/PHYSICAL_VALIDATION.md) — real hardware  
- [`docs/HUMAN_ACTIONS.md`](docs/HUMAN_ACTIONS.md) — Tailscale, phone, physical steps that still need a human  

---

## Status (honest)

Verified in declared VM / lab environments. Evidence: [`docs/BUILD_STATUS.md`](docs/BUILD_STATUS.md) · [`tests/evidence/`](tests/evidence/).

| Area | Status |
|------|--------|
| Bootable live ISO (aarch64 + x86_64) | VERIFIED |
| UEFI install + reboot persistence | VERIFIED (QEMU aarch64 + x86_64) |
| Family / Personal / Server editions | VERIFIED (eval / install smokes) |
| VK branding (splash / login / wallpaper) | VERIFIED (eval) |
| Physical install on your laptop | Needs you + spare disk |
| Tailscale from phones | Needs your Tailscale account |
| Interactive remote desktop | PARTIAL in lab; use a real GUI client |

We will **not** claim “works on any laptop” or “reachable from any phone” until matching evidence exists.

---

## Developer quick start

Requires **aarch64** or **x86_64** Linux with Nix + flakes (or the Docker helpers under `scripts/`).

```bash
# System closures
nix build .#vm-dev-toplevel          # Personal (aarch64)
nix build .#vm-dev-x86_64            # Personal (x86_64)
nix build .#vm-family-toplevel       # Family desktop
nix build .#vm-server-toplevel       # Server
nix build .#vm-dev-rdp-toplevel      # Personal + xrdp

# Live ISOs
nix build .#vm-dev-iso
nix build .#vm-dev-iso-x86_64
nix build .#vm-server-iso
```

Other machines: `vm-lab`, `vm-oslab`, `vm-klab`, `vm-ai` (+ matching `*-iso` where defined).

Builder notes: [`docs/ENVIRONMENT.md`](docs/ENVIRONMENT.md).

---

## Repository map

```text
sovereign-home/
├── branding/              # VK logos & wallpaper
├── flake.nix              # NixOS configurations & packages
├── machines/              # vm-dev, vm-family, vm-server, labs, ISOs
├── modules/               # base, Plasma, branding, profiles, installer, services
├── users/                 # lab owner / family accounts (synthetic)
├── specs/                 # one active SPEC per task wave
├── docs/                  # requirements, ADRs, install, status, recovery
├── scripts/               # ISO build & QEMU smoke helpers
├── releases/              # ISOs + MANIFEST (large binaries; not all in git)
└── tests/evidence/        # VERIFIED / PARTIAL / BLOCKED records
```

### Documentation

| Doc | Purpose |
|-----|---------|
| [`docs/INSTALL.md`](docs/INSTALL.md) | Installation reference |
| [`docs/FIRST_BOOT.md`](docs/FIRST_BOOT.md) | Post-install identity |
| [`docs/SERVER.md`](docs/SERVER.md) | Server edition |
| [`docs/CONNECTIVITY.md`](docs/CONNECTIVITY.md) · [`docs/MOBILE.md`](docs/MOBILE.md) | Tailscale & clients |
| [`docs/REMOTE_DESKTOP.md`](docs/REMOTE_DESKTOP.md) | xrdp / KRdp |
| [`docs/FAMILY.md`](docs/FAMILY.md) · [`docs/RECOVERY.md`](docs/RECOVERY.md) | Family UX & recovery |
| [`docs/REQUIREMENTS.md`](docs/REQUIREMENTS.md) | Stable requirement IDs |
| [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) | Planes & independence rules |
| [`docs/BUILD_STATUS.md`](docs/BUILD_STATUS.md) | Evidence dashboard |
| [`docs/adr/`](docs/adr/) | Architecture Decision Records |
| [`AGENTS.md`](AGENTS.md) | Notes for coding agents |

---

## Design principles

1. **Upstream-first** — feature → config → extension → small integration → custom → fork (last)  
2. **Evidence over narrative** — VERIFIED needs revision, env, test id, result, date, limitations  
3. **Safety before polish** — no secrets in git; synthetic data only; destructive ops need explicit approval  
4. **Zero production kernel patches** — Kernel Lab is isolated  

---

## What this is *not*

- A substitute web portal or Compose “home cloud”  
- A claimed universal installer for every laptop (physical pilot still open)  
- Production-ready remote access or backup restore until those are VERIFIED  
- Something that infers your family hardware from a macOS development host  

---

## License & contribution

Private family product under active construction. Coordinate before physical installs, USB writes, Tailscale enrollment, or publishing release ISOs.

---

<p align="center">
  <img src="branding/assets/logo-horizontal.png" alt="VK — Private family OS" width="420" />
</p>

<p align="center">
  <em>Built on NixOS · Plasma · upstream Linux · Podman · honest evidence.</em>
</p>
