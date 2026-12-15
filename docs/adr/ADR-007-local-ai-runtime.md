# ADR-007: Local AI runtime (Ollama)

## Status

Accepted (2026-12-15)

## Decision

M8 local LLM / private assistant experiments use **Ollama** from nixpkgs via NixOS `services.ollama` on an isolated **`vm-ai`** (AI lab) host. Personal/family desktop profiles do **not** import the AI profile by default.

## Why

- Upstream-first: packaged in nixpkgs; first-class NixOS module
- Local-only by default (`127.0.0.1`) — aligns with REQ-PRIVACY / REQ-AI-LOCAL
- Failure of AI must not block ordinary desktop use (REQ-INDEPENDENCE)
- Avoids inventing a custom inference server

## Alternatives considered

| Option | Why not (now) |
|--------|----------------|
| llama.cpp only | Excellent engine; weaker out-of-box service UX than Ollama for family-lab trials |
| Official container only | Viable later; NixOS module is simpler for lab VM/ISO smoke |
| Cloud API assistants | Conflicts with private-local intent of REQ-AI-LOCAL as the default path |

## Consequences

- Model weights are often **open-weight ≠ OSI open-source** — document each promoted model in `docs/OPEN_SOURCE.md` / AI notes before family use
- Automated smoke must **not** pull multi-GB models; verify service + CLI only
- No secrets/API keys in git; no family data as training/prompt material in lab
- Promoting AI onto personal/family profiles requires a deliberate SPEC + evidence

## Reconsideration triggers

- Ollama unavailable/broken on target arch with no upstream fix path
- Demonstrated need for a different primary runtime (then new ADR)
