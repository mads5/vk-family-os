# Verification report — M11–M16

Generated during autonomous M11–M16 execution wave. Statuses are evidence-based.

- GitHub: `https://github.com/mads5/sovereign-home` branch `main`
- Final commit: `87824b2f543fd03c02bc93c78025dfa449750e6d` (push verified against `origin/main`)

## Completed (achievable in this environment)

| Milestone | Outcome | Status |
|-----------|---------|--------|
| M11A | aarch64 UEFI `sovereign-install` persist | **VERIFIED** (`tests/evidence/M11A-uefi-install-smoke.md`) |
| M11B | Hardware matrix + physical procedure | **IMPLEMENTED** (physical pilot **BLOCKED**) |
| M11C | SHA-256 + `releases/MANIFEST.md` + install docs | **IMPLEMENTED** |
| M12 | First-boot identity module | **IMPLEMENTED** + eval **VERIFIED** |
| M13 | `vm-server` edition + ADR-008 | **IMPLEMENTED** + eval **VERIFIED** (install smoke when present) |
| M14 | Tailscale module + docs | **IMPLEMENTED** (auth **BLOCKED**) |
| M15 | Client guides | **IMPLEMENTED** (phone E2E **BLOCKED**) |
| M16 | xrdp module + `#vm-dev-rdp` | **IMPLEMENTED** + eval **VERIFIED** (interactive RDP **NOT VERIFIED**) |

## Release artifacts (local, not in git)

| Artifact | Location |
|----------|----------|
| Personal aarch64 ISO | `releases/sovereign-home-m1-aarch64.iso` |
| Personal x86_64 ISO | `releases/sovereign-home-m1-x86_64.iso` |
| Checksums / manifest | `releases/*.sha256`, `releases/MANIFEST.md` |
| Lab/AI/OS/KLab ISOs | `releases/sovereign-*-aarch64.iso` |

Rebuild server ISO: `nix build .#vm-server-iso` (not yet published to `releases/` unless build step completed).

## Tests

| Test | Result |
|------|--------|
| M11A UEFI helper install | PASSED |
| M11–M16 toplevel eval | PASSED (`tests/evidence/M11-M16-eval-smoke.md`) |
| M13 server install smoke | see evidence file if present |
| Calamares GUI | NOT EXECUTED |
| x86_64 UEFI install | NOT EXECUTED |
| Tailscale auth + independent client | NOT EXECUTED (BLOCKED) |
| Phone apps E2E | NOT EXECUTED (BLOCKED) |
| Interactive freerdp session | NOT EXECUTED |

## Human checklist

See `docs/HUMAN_ACTIONS.md`.
