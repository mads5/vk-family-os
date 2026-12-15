# Deployment Gap Audit — Sovereign Home V2

Date (UTC): 2026-12-15  
Source revision audited: `b3eaa3b`  
Working tree: clean on `main`  
Auditor: Cursor agent (CURSOR_PROMPT V2 epic)

## Purpose

Reclassify M0–M10 achievements using deployment-relevant evidence levels. Identify what prevents a user from installing Sovereign Home on a supported computer and accessing the ecosystem from independent devices.

## Evidence level legend (this audit)

| Level | Meaning |
|-------|---------|
| E0 | Configuration evaluates |
| E1 | Artifact built |
| E2 | Live boot verified (declared env) |
| E3 | Installed system verified (media removed) |
| E4 | Physical hardware verified |
| E5 | Persistent service runtime verified |
| E6 | Independent device / private remote access verified |
| E7 | Restore / DR verified |
| E8 | End-user acceptance verified |

Statuses below use: **achieved level → does not establish**.

---

## Repository facts (verified this session)

- Commit: `b3eaa3b` — matches briefing checkpoint.
- Flake: NixOS configs for `vm-dev`, `vm-family`, `vm-lab`, `vm-oslab`, `vm-klab`, `vm-ai` (+ ISO variants); x86_64 package only `vm-dev-iso`.
- Desktop ISOs import `installation-cd-graphical-calamares-plasma6.nix` + personal/owner modules.
- Lab ISOs use `installation-cd-minimal.nix`.
- No dedicated `personal-installer` / `family-installer` / `server-installer` release targets yet.
- No `docs/HARDWARE_COMPATIBILITY.md` matrix beyond provisional rows in `HARDWARE.md`.

---

## Milestone reclassification

| Area | Prior claim | Honest level | Does **not** establish |
|------|-------------|--------------|-------------------------|
| M1 aarch64 live ISO + Plasma | VERIFIED | **E2** (QEMU HVF) | Physical install; Calamares path; universal PC support |
| M1 / M11A installed-disk persistence | VERIFIED | **E3** (QEMU UEFI aarch64) via **`sovereign-install`** + prior CLI flake path | Calamares GUI install; x86_64 UEFI install; physical disk |
| M1 x86_64 ISO boot | VERIFIED | **E2** (QEMU TCG BIOS + SSH) | UEFI x86 install; GUI; physical PC; persistence |
| M2 personal/family UX | VERIFIED / IMPLEMENTED | **E2** live / **E0–E1** family eval | Family installed-disk; Kickoff click automation |
| M3 capability registry | VERIFIED | **E2** on live ISO | Post-install registry on Calamares-installed system |
| M4 Open Source Lab | VERIFIED runtime | **E2** lab ISO | Integration from installed Personal Edition |
| M5 Kernel Lab | VERIFIED runtime | **E2** lab ISO | Custom kernel build→boot learning workflow |
| M6 Podman lab infra | VERIFIED | **E0–E5\*** lab | Persistent non-QEMU server; Tailscale **auth** |
| M7 Nextcloud/Immich/Jellyfin | VERIFIED lab HTTP | **E5** synthetic on lab disk | Phone clients; HTTPS; production restore; E6 |
| M8 Ollama | VERIFIED runtime | **E5** service up, **empty models** | Real inference (REQ-AI-INFERENCE gap) |
| M9 explore profiles | VERIFIED eval | **E0–E1** (`vm-dev-toplevel`) | Live GUI astronomy interaction |
| M10 family-ready | VERIFIED eval | **E0–E1** + docs | Timed soak; real restore; E8 family adoption |

\*M7 lab runtime used hostfwd to guest services — not an independent phone on another network (**not E6**).

---

## Critical installer finding (Task 2)

### Live ISO (`machines/vm-dev-iso*`)

Imports:

- `modules/base.nix`, `desktop-plasma.nix`, `profiles/personal.nix`, `users/owner`
- `installation-cd-graphical-calamares-plasma6.nix`

So the **live** environment is personalized. That does **not** prove Calamares writes that flake configuration onto the target disk.

### Installed-disk evidence (`qemu-install-persist-smoke.sh`)

Explicitly labeled:

> M1 installed-disk persistence smoke (**no Calamares GUI**).  
> Method: live ISO → CLI `nixos-install --flake #vm-dev` → qcow2 reboot.

Evidence: `tests/evidence/M1-2026-12-15-persist-smoke.md`.

### Gap

| Path | Status |
|------|--------|
| CLI flake install → persistent Sovereign Home | E3 on aarch64 QEMU |
| `sovereign-install` (flake-bundle ISO) → persistent Sovereign Home | E3 on aarch64 QEMU UEFI (`tests/evidence/M11A-uefi-install-smoke.md`) |
| Calamares GUI → persistent Sovereign Home | **NOT TESTED** |
| UEFI x86_64 install → persistent Sovereign Home | **NOT TESTED** (x86 evidence is live BIOS boot + toplevel eval) |
| Physical USB → install → reboot without USB | **NOT TESTED** |

**Closing action:** M11A scripted path closed on aarch64 VM. Remaining: Calamares GUI evidence (separate), x86_64 UEFI smoke (optional/TCG), M11B physical. Prefer upstream Calamares/NixOS mechanisms; do not assume live imports propagate.

---

## Outcome gap map (V2 goals)

### OUTCOME A — Installable OS

| Missing | Action |
|---------|--------|
| Declared primary target (x86_64 UEFI) | ADR + HARDWARE matrix |
| Release installer artifact naming/checksums | M11C release packaging |
| Calamares (or documented supported) install proof | M11A acceptance test |
| USB creation guides (macOS/Windows/Linux) | Docs; do not auto-write USB |

### OUTCOME B — Persistent personal OS

| Missing | Action |
|---------|--------|
| Installer → flake/config persistence | M11A core |
| Unique machine identity (no cloned SSH/Tailscale secrets) | M12 first-run |
| Update/rollback on **installed** system (not only generations design) | M11A/M12 tests |

### OUTCOME C — Private home server

| Missing | Action |
|---------|--------|
| Production server profile ≠ `vm-lab` rename | M13 |
| Persistent storage identity checks beyond `.ready` | M13 |
| Authenticated Tailscale membership | M14 |
| Backup **restore** (E7) | M19 |

### OUTCOME D — Multi-device access

| Missing | Action |
|---------|--------|
| Independent client on different network | M14 E6 test |
| HTTPS/trust for mobile clients | M14/M15 |
| Device revoke | M14 |
| Official Android/iOS client workflows | M15 |

### OUTCOME E — Complete personal computing

| Missing | Action |
|---------|--------|
| Real Ollama model inference | M17 |
| Lab entry from installed Personal Edition | M18 |
| Astronomy GUI interaction on installed desktop | M18 |
| REQ-DOCS-ARCHIVE, home automation | Deferred after A–D |

---

## What works today (do not discard)

- Rebuildable NixOS flake with pinned lock.
- aarch64 QEMU live desktop + CLI-installed persistent `vm-dev` disk.
- x86_64 live ISO boots under TCG (BIOS path).
- Composable profiles (personal/family/explore/ai/labs).
- Lab Podman providers with synthetic data and fail-closed gates.
- Documented independence rules and recovery notes.
- Zero production kernel patches.

## What must not be claimed

- “Installable on any laptop.”
- “Accessible from any device” (no E6 evidence).
- Calamares install preserves Sovereign Home.
- Family-ready production (eval/docs only).
- Working local AI (no model response).
- Verified backup restore.

---

## Provisional support categories (until ADR)

| Category | Scope | Status |
|----------|-------|--------|
| PRIMARY | Generic x86_64 UEFI PC/laptop | Target; not verified |
| SECONDARY | x86_64 mini-PC / home server | Not started |
| VIRTUAL | aarch64 + x86_64 QEMU | Partial (see above) |
| DEVICE-SPECIFIC | Physical ARM64 boards / Apple Silicon native Linux | Unsupported / separate |
| Dev host | MacBook Air M5 macOS | Not a product install target |

---

## Immediate work order (aligned with epic Tasks 1–6)

1. ~~Repository audit~~ (this document).
2. Installer-path fix design + SPEC-M11A.
3. Implement installed-system configuration for release installer.
4. Build x86_64 UEFI-capable install candidate (when builder allows).
5. Full clean-disk install test (scripted flake path first; Calamares labeled separately).
6. Only then: first-run, persistent server, Tailscale E6, etc.

## Required human inputs (do not invent)

- First physical PC model + spare disk / backup status before E4.
- Tailscale account authorization before real enrollment.
- Approval before USB write, disk wipe, or publishing releases.
