# ADR-007: Local AI runtime (Ollama)

## Status

Accepted (2026-12-15); **Amended (2026-12-16)** by SPEC-M22 — desktop default.

## Decision

M8/M22 local LLM / private assistant uses **Ollama** from nixpkgs via NixOS `services.ollama`.

- **Default:** personal and family desktop profiles enable `sovereign.ai` (persistent local AI on every desktop).
- **Optional:** dedicated `vm-ai` / AI ISO remains available for heavier isolated experiments; it is **not** required for desktop AI and is **not** the only place AI may run.
- Listen on localhost (`127.0.0.1`) by default.
- OpenClaw is an optional upstream agent install on those desktops (documented; not a packaged nixpkgs module yet).

## Why

- Upstream-first: packaged in nixpkgs; first-class NixOS module
- Local-only by default — aligns with REQ-PRIVACY / REQ-AI-LOCAL
- Failure of AI must not block ordinary desktop use (REQ-INDEPENDENCE): Ollama is a service, not a Plasma dependency
- Owner decision (M22): AI belongs on every family desktop as a permanent feature, not only a disposable lab VM

## Alternatives considered

| Option | Why not (now) |
|--------|----------------|
| llama.cpp only | Excellent engine; weaker out-of-box service UX than Ollama |
| Official container only | Viable later; NixOS module is simpler for desktop + lab |
| Cloud API assistants | Conflicts with private-local intent of REQ-AI-LOCAL as the default path |
| Lab-only forever (pre-M22) | Rejected by owner: wanted on every desktop, non-disposable |

## Consequences

- Model weights are often **open-weight ≠ OSI open-source** — document each promoted model in `docs/OPEN_SOURCE.md` / AI notes before relying on them for family workflows
- Automated smoke must **not** pull multi-GB models; verify service + CLI only
- No secrets/API keys in git; no family data as training/prompt material in automated tests
- Desktop closure grows by Ollama; RAM use when the service is running
- Historical M8/M10/M21 evidence that asserted “no AI on family” is **superseded** for product intent; keep files as historical

## Reconsideration triggers

- Ollama unavailable/broken on target arch with no upstream fix path
- Demonstrated need for a different primary runtime (then new ADR)
- Desire to remove AI from family edition again (new SPEC)
