# Requirements Traceability Register

Statuses follow the evidence model (UNKNOWN, NOT STARTED, DESIGN ADDRESSED, IMPLEMENTED, VERIFIED, STALE, BLOCKED, FAILED, DEFERRED, NOT APPLICABLE).

Changes to requirement text or removal require owner approval.

| ID | Requirement | Status | Milestone | Notes |
|----|-------------|--------|-----------|-------|
| REQ-OS-BOOT | Personalized bootable Linux OS with reproducible install artifact | VERIFIED* | M1 | *aarch64 QEMU; physical HW unverified |
| REQ-DESKTOP | Native Linux desktop experience | VERIFIED* | M1–M2 | *Plasma Wayland session in headless QEMU |
| REQ-PROFILES | Composable user/device profiles | IMPLEMENTED | M1–M2 | `personal` + `family` (`vm-family`); others deferred |
| REQ-UPDATES | Controlled updates + recovery/rollback path | DESIGN ADDRESSED | M1/M10 | NixOS generations |
| REQ-KERNEL-PROD | Upstream-supported production kernel, zero mystery patches | DESIGN ADDRESSED | M1 | ADR-003 |
| REQ-KERNEL-LAB | Isolated kernel engineering lab | IMPLEMENTED* | M5 | *vm-klab + docs; no production patches |
| REQ-NEXTCLOUD | Nextcloud private family cloud | IMPLEMENTED* | M7 | *lab Podman on `vm-lab`; gated; eval VERIFIED |
| REQ-IMMICH | Immich family photos/videos; never sole copy | IMPLEMENTED* | M7 | *lab stack from official compose images; synthetic only |
| REQ-JELLYFIN | Jellyfin private media | IMPLEMENTED* | M7 | *lab Podman; localhost; gated |
| REQ-TAILSCALE | Tailscale private networking | IMPLEMENTED* | M6 | *client on `vm-lab`; auth out-of-band (no secrets in git) |
| REQ-AI-LOCAL | Local LLMs / private assistants | DEFERRED | M8 | Not required for desktop |
| REQ-SPACE | Astronomy/space exploration tools | DEFERRED | M9 | |
| REQ-SCIENCE | Scientific apps/simulations | DEFERRED | M9 | |
| REQ-DEV | Software development + side projects | DEFERRED | M9 | |
| REQ-SELFHOST | Self-hosted applications platform | IMPLEMENTED* | M6–M7 | *Podman runtime + lab host; providers are M7 |
| REQ-PKM | Personal knowledge management | DEFERRED | M9 | |
| REQ-DOCS-ARCHIVE | Family documents and archives | DEFERRED | M7 | |
| REQ-LEARNING | Learning applications | DEFERRED | M9 | |
| REQ-HOME-AUTO | Home automation readiness | DEFERRED | post-M10 | Open architecture; not MVP |
| REQ-PRIVACY | Privacy and digital ownership | DESIGN ADDRESSED | ongoing | |
| REQ-BACKUP | Backup and disaster recovery | IMPLEMENTED* | M6 | *lab backup staging layout + recovery notes; no family restore yet |
| REQ-LAB | Open Source Lab (discover→isolate→promote/remove) | IMPLEMENTED* | M4 | *vm-oslab + LAB.md workflow; promote path is manual SPEC |
| REQ-FAMILY-UX | Simple non-technical family experience | IMPLEMENTED | M2/M10 | Family dirs/menu on `vm-family`; adoption gate remains M10 |
| REQ-OWNER-UX | Advanced owner experience | VERIFIED* | M2 | *dirs + desktop entries on live ISO; Kickoff click not automated |
| REQ-EXTENSIBLE | Long-term extensibility / replaceable providers | DESIGN ADDRESSED | ongoing | |
| REQ-INDEPENDENCE | Desktop↔server independence; AI/UI non-mandatory | DESIGN ADDRESSED | M1+ | |
| REQ-OSS | Open-source preference + documented exceptions | DESIGN ADDRESSED | M0 | see OPEN_SOURCE.md |
| REQ-REPRO | Rebuildable config; pinned inputs; artifact provenance | VERIFIED* | M1 | *flake.lock + ISO sha256; not bit-reproducible claim |
| REQ-OWNER-AWAY | Family usable 30 days without owner; recoverable by trusted tech | DEFERRED | M10 | |
