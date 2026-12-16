# Build Status

Updated: 2026-12-16 (M23 open-build updates)

| Component | Status | Evidence |
|-----------|--------|----------|
| M1–M3 | VERIFIED | prior evidence |
| M6 private infra | VERIFIED | `tests/evidence/M6-infra-smoke.md` |
| M7 family services (eval) | VERIFIED | `tests/evidence/M7-family-cloud-smoke.md` |
| M7 lab runtime | VERIFIED | `tests/evidence/M7-lab-runtime.md` |
| x86_64 boot | VERIFIED | `tests/evidence/M1-x86_64-boot-smoke.md` (TCG BIOS + SSH) |

## M4 / M5

| Component | Status | Evidence |
|-----------|--------|----------|
| SPEC-M4 Open Source Lab (runtime) | VERIFIED | `tests/evidence/M4-lab-runtime.md` |
| SPEC-M5 Kernel Lab (runtime) | VERIFIED | `tests/evidence/M5-lab-runtime.md` |
| Production kernel patches | **0** | ADR-003 |

## M8–M10

| Component | Status | Evidence |
|-----------|--------|----------|
| SPEC-M8 AI local (runtime) | VERIFIED | `tests/evidence/M8-ai-runtime.md` (no model pull) |
| SPEC-M9 Explore/dev (eval) | VERIFIED | `tests/evidence/M9-explore-smoke.md` |
| SPEC-M10 Family-ready (eval) | VERIFIED | `tests/evidence/M10-family-smoke.md` |

## Branding

| Component | Status | Evidence |
|-----------|--------|----------|
| VK display name + Plymouth/SDDM/wallpaper module | VERIFIED (eval) | `tests/evidence/VK-branding-eval.md` |

## M21 desktop apps

| Component | Status | Evidence |
|-----------|--------|----------|
| SPEC-M21 Flatpak + Discover + LibreOffice + VSCodium + household essentials | VERIFIED (eval) | `tests/evidence/M21-desktop-apps-eval.md` |
| Discover GUI / Flathub install E2E | NOT TESTED | needs GUI + network |

## M22 desktop AI (permanent)

| Component | Status | Evidence |
|-----------|--------|----------|
| SPEC-M22 Ollama on personal + family desktops | VERIFIED (eval) | `tests/evidence/M22-ai-desktop-eval.md` |
| OpenClaw desktop docs (not packaged) | DESIGN ADDRESSED | `docs/AI.md`, `modules/profiles/ai.nix` |
| ADR-007 amended (desktop default) | DESIGN ADDRESSED | `docs/adr/ADR-007-local-ai-runtime.md` |

## M23 open-build updates

| Component | Status | Evidence |
|-----------|--------|----------|
| SPEC-M23 channel = GitHub `main` + update helper + ship script + CI | IMPLEMENTED | `docs/UPDATES.md`, `scripts/ship-open-build.sh`, `.github/workflows/open-build.yml` |
| Live rebuild smoke from `github:mads5/vk-family-os` | NOT TESTED | needs network rebuild on a machine |

## M11–M16 (V2 deployment)

| Component | Status | Evidence |
|-----------|--------|----------|
| M11A UEFI `sovereign-install` (aarch64) | VERIFIED | `tests/evidence/M11A-uefi-install-smoke.md` |
| M11A Calamares presence probe | PARTIAL | `tests/evidence/M11A-calamares-probe.md` (bin OK; bridge missing on current aarch64 ISO) |
| M11A Calamares GUI persist | NOT TESTED | `docs/CALAMARES.md` |
| M11A x86_64 UEFI install | VERIFIED | `tests/evidence/M11A-uefi-x86-install-smoke.md` (TCG UEFI + sovereign-install) |
| M11B hardware matrix + procedure | IMPLEMENTED | `docs/HARDWARE.md`, `docs/PHYSICAL_VALIDATION.md` |
| M11B physical pilot | BLOCKED | needs human + authorized disk |
| M11C release checksums/manifest | IMPLEMENTED | `releases/MANIFEST.md`, `scripts/release-manifest.sh` |
| M12 first-boot identity | VERIFIED (on server install) | `tests/evidence/M13-server-install-smoke.md` + eval |
| M13 `vm-server` edition | VERIFIED (VM install) | `tests/evidence/M13-server-install-smoke.md` |
| M14 Tailscale module + docs | IMPLEMENTED | `modules/services/tailscale-access.nix` |
| M14 authenticated independent access | BLOCKED | needs owner Tailscale account |
| M15 client guides | IMPLEMENTED | `docs/MOBILE.md`, `docs/CONNECTIVITY.md` |
| M15 phone E2E | BLOCKED | needs device + auth |
| M16 remote desktop module | IMPLEMENTED | `modules/services/remote-desktop.nix`, `#vm-dev-rdp` |
| M16 interactive RDP session | PARTIAL | `tests/evidence/M16-rdp-smoke.md` (xrdp listen OK; freerdp MCS/TLS fail on headless virtio-gpu) |

## Roadmap

**Active:** close human checklist in `docs/HUMAN_ACTIONS.md`. Lab achievements ≠ universal install / any-device access until blockers clear.
