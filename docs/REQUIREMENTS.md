# Requirements Traceability Register

Statuses follow the evidence model (UNKNOWN, NOT STARTED, DESIGN ADDRESSED, IMPLEMENTED, VERIFIED, STALE, BLOCKED, FAILED, DEFERRED, NOT APPLICABLE).

Changes to requirement text or removal require owner approval.

| ID | Requirement | Status | Milestone | Notes |
|----|-------------|--------|-----------|-------|
| REQ-OS-BOOT | Personalized bootable Linux OS with reproducible install artifact | VERIFIED* | M1 | *aarch64 QEMU HVF + x86_64 QEMU TCG; physical HW unverified |
| REQ-DESKTOP | Native Linux desktop experience | VERIFIED* | M1–M2 | *Plasma Wayland session in headless QEMU |
| REQ-PROFILES | Composable user/device profiles | IMPLEMENTED | M1–M2 | `personal` + `family` (`vm-family`); others deferred |
| REQ-UPDATES | Controlled updates + recovery/rollback path | VERIFIED* | M1/M10 | *generations + family configurationLimit; runbook; eval smoke |
| REQ-KERNEL-PROD | Upstream-supported production kernel, zero mystery patches | DESIGN ADDRESSED | M1 | ADR-003 |
| REQ-KERNEL-LAB | Isolated kernel engineering lab | IMPLEMENTED* | M5 | *vm-klab live ISO runtime VERIFIED; production patches **0** |
| REQ-NEXTCLOUD | Nextcloud private family cloud | IMPLEMENTED* | M7 | *lab Podman on disk-backed lab; gated; runtime VERIFIED |
| REQ-IMMICH | Immich family photos/videos; never sole copy | IMPLEMENTED* | M7 | *official compose images; synthetic only; runtime VERIFIED |
| REQ-JELLYFIN | Jellyfin private media | IMPLEMENTED* | M7 | *lab Podman; gated; runtime VERIFIED |
| REQ-TAILSCALE | Tailscale private networking | IMPLEMENTED* | M6 | *client on `vm-lab`; auth out-of-band (no secrets in git) |
| REQ-AI-LOCAL | Local LLMs / private assistants | IMPLEMENTED* | M8 | *Ollama on `vm-ai` lab; not on personal desktop; runtime VERIFIED (no model pull) |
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
