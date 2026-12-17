# Requirements Traceability Register

Statuses follow the evidence model (UNKNOWN, NOT STARTED, DESIGN ADDRESSED, IMPLEMENTED, VERIFIED, STALE, BLOCKED, FAILED, DEFERRED, NOT APPLICABLE).

Changes to requirement text or removal require owner approval.

| ID | Requirement | Status | Milestone | Notes |
|----|-------------|--------|-----------|-------|
| REQ-OS-BOOT | Personalized bootable Linux OS with reproducible install artifact | VERIFIED* | M1 | *aarch64 QEMU HVF + x86_64 QEMU TCG; physical HW unverified |
| REQ-DESKTOP | Native Linux desktop experience | VERIFIED* | M1–M2 | *Plasma Wayland session in headless QEMU |
| REQ-PROFILES | Composable user/device profiles | IMPLEMENTED | M1–M2 | `personal` + `family` (`vm-family`); others deferred |
| REQ-UPDATES | Controlled updates + recovery/rollback path | VERIFIED* | M1/M10/M23 | *generations + family configurationLimit; open-build channel = GitHub main (SPEC-M23) |
| REQ-OPEN-BUILD-UPDATES | Improvements on main available as updates to open builds | IMPLEMENTED | M23 | *docs/UPDATES.md + vk-os-update + ship-open-build.sh + CI; must push main |
| REQ-KERNEL-PROD | Upstream-supported production kernel, zero mystery patches | DESIGN ADDRESSED | M1 | ADR-003 |
| REQ-KERNEL-LAB | Isolated kernel engineering lab | IMPLEMENTED* | M5 | *vm-klab live ISO runtime VERIFIED; production patches **0** |
| REQ-NEXTCLOUD | Nextcloud private family cloud | IMPLEMENTED* | M7 | *lab Podman on disk-backed lab; gated; runtime VERIFIED |
| REQ-IMMICH | Immich family photos/videos; never sole copy | IMPLEMENTED* | M7 | *official compose images; synthetic only; runtime VERIFIED |
| REQ-JELLYFIN | Jellyfin private media | IMPLEMENTED* | M7 | *lab Podman; gated; runtime VERIFIED |
| REQ-TAILSCALE | Tailscale private networking | IMPLEMENTED* | M6 | *client on `vm-lab`; auth out-of-band (no secrets in git) |
| REQ-AI-LOCAL | Local LLMs / private assistants | IMPLEMENTED* | M8/M22 | *Ollama on personal + family desktops (SPEC-M22); optional `vm-ai`; runtime path from M8; no model pull in smoke |
| REQ-SPACE | Astronomy/space exploration tools | VERIFIED* | M9 | *stellarium on personal/explore; eval smoke |
| REQ-SCIENCE | Scientific apps/simulations | VERIFIED* | M9 | *gnuplot + units lean helpers; not full sim stack |
| REQ-DEV | Software development + side projects | VERIFIED* | M9 | *developer profile on personal/explore; eval smoke |
| REQ-SELFHOST | Self-hosted applications platform | IMPLEMENTED* | M6–M7 | *Podman runtime + lab host; providers are M7 |
| REQ-PKM | Personal knowledge management | VERIFIED* | M9 | *kdePackages.ghostwriter; not cloud SaaS |
| REQ-DOCS-ARCHIVE | Family documents and archives | DEFERRED | M7 | |
| REQ-LEARNING | Learning applications | VERIFIED* | M9 | *anki on personal/explore; not family default |
| REQ-HOME-AUTO | Home automation readiness | DEFERRED | post-M10 | Open architecture; not MVP |
| REQ-PRIVACY | Privacy and digital ownership | DESIGN ADDRESSED | ongoing | |
| REQ-BACKUP | Backup and disaster recovery | IMPLEMENTED* | M6 | *lab backup staging layout + recovery notes; no family restore yet |
| REQ-LAB | Open Source Lab (discover→isolate→promote/remove) | IMPLEMENTED* | M4 | *vm-oslab + live ISO runtime VERIFIED; promote path is manual SPEC |
| REQ-FAMILY-UX | Simple non-technical family experience | VERIFIED* | M2/M10 | *viewers + Help + Kickoff; eval smoke; GUI click not automated |
| REQ-OWNER-UX | Advanced owner experience | VERIFIED* | M2 | *dirs + desktop entries on live ISO; Kickoff click not automated |
| REQ-EXTENSIBLE | Long-term extensibility / replaceable providers | DESIGN ADDRESSED | ongoing | |
| REQ-INDEPENDENCE | Desktop↔server independence; AI/UI non-mandatory | DESIGN ADDRESSED | M1+ | |
| REQ-OSS | Open-source preference + documented exceptions | DESIGN ADDRESSED | M0 | see OPEN_SOURCE.md |
| REQ-REPRO | Rebuildable config; pinned inputs; artifact provenance | VERIFIED* | M1 | *flake.lock + ISO sha256; not bit-reproducible claim |
| REQ-OWNER-AWAY | Family usable 30 days without owner; recoverable by trusted tech | VERIFIED* | M10 | *design + runbook + eval; not a timed household soak |
| REQ-INSTALL-ARTIFACT | Reproducible, accessible installation artifact | VERIFIED* | M11A/M11C | *aarch64 ISO + sovereign-install E3; checksums/manifest; physical USB human |
| REQ-INSTALL-UX | Usable installation experience | PARTIAL | M11A | *sovereign-install VERIFIED; Calamares NOT TESTED |
| REQ-INSTALL-PERSISTENCE | Sovereign config survives install + reboot | VERIFIED* | M11A | *sovereign-install E3 aarch64 UEFI; Calamares NOT TESTED; x86 UEFI pending |
| REQ-HW-MATRIX | Declared hardware compatibility | IMPLEMENTED* | M11B | *matrix + physical procedure; physical VERIFIED rows BLOCKED |
| REQ-BOOT-UEFI | Verified modern UEFI boot/install | VERIFIED* | M11A | *aarch64 HVF install E3; x86 UEFI install NOT TESTED |
| REQ-BOOT-LEGACY | Legacy BIOS where justified | PARTIAL | M1 | *x86 live BIOS smoke only |
| REQ-FIRST-RUN | Working user/device onboarding | VERIFIED* | M12 | *identity on installed #vm-server; GUI wizard not claimed |
| REQ-SERVER-DEPLOY | Persistent home-server installation | VERIFIED* | M13 | *UEFI install #vm-server + first-boot; services .ready not in that smoke |
| REQ-REMOTE-ACCESS | Authenticated private service connectivity | PARTIAL | M14 | *sovereign.tailscale module; auth connectivity BLOCKED |
| REQ-MOBILE-CLIENTS | Supported Android/iOS access | IMPLEMENTED* | M15 | *docs/MOBILE.md; phone E2E BLOCKED without device+auth |
| REQ-BACKUP-RESTORE | Demonstrated backup restoration | NOT STARTED | M19 | staging only today |
| REQ-AI-INFERENCE | Real local model response | NOT STARTED | M17 | Ollama up; no model |
| REQ-RELEASE | Verifiable installable release distribution | IMPLEMENTED* | M11C | *MANIFEST + sha256 sidecars; ISOs not in git |
| REQ-DEPLOYMENT-E2E | Install→remote-access journey | NOT STARTED | M20 | |
| REQ-APP-STORE | Family-facing Linux app store (Plasma Discover + Flatpak/Flathub) | VERIFIED* | M21 | *eval; Discover GUI / Flatpak install not automated |
| REQ-OFFICE | Office suite for documents/spreadsheets/presentations | VERIFIED* | M21 | *libreoffice-fresh; eval closure |
| REQ-IDE | Code editor / IDE for owner and family desktop | VERIFIED* | M21 | *vscodium; eval closure |
| REQ-OPENCLAW-LAB | Optional OpenClaw personal agent on AI lab only | SUPERSEDED | M21 | *replaced by REQ-OPENCLAW-DESKTOP (SPEC-M22) — ID retained, do not delete |
| REQ-OPENCLAW-DESKTOP | Optional OpenClaw agent installable on every desktop | IMPLEMENTED* | M22 | *vk-openclaw npm install to ~/.local/share/vk-openclaw on first run; OrbStack smoke installed 2026.12.13 |
| REQ-MAIL | Email client for family/owner desktop | VERIFIED* | M21 | *thunderbird; eval |
| REQ-CHAT | Chat / messaging client | VERIFIED* | M21 | *element-desktop; eval |
| REQ-VIDEO-PLAYER | Video playback | VERIFIED* | M21 | *vlc; eval |
| REQ-VIDEO-CALLS | Video calling | VERIFIED* | M21 | *Jitsi Firefox launcher + Element calls; eval |
| REQ-PASSWORDS | Local password manager | VERIFIED* | M21 | *keepassxc; eval |
| REQ-MAPS | Maps / navigation | VERIFIED* | M21 | *organicmaps (OMaps); eval |
| REQ-CAMERA | Webcam / camera app | VERIFIED* | M21 | *kamoso; eval |
| REQ-PRINTING | Printing stack | VERIFIED* | M21 | *CUPS + gutenprint; eval |
| REQ-PIM | Calendar / contacts | VERIFIED* | M21 | *thunderbird + merkuro; eval |
