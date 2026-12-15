# SPEC-M8: Local AI (lab)

## Specification ID

SPEC-M8-ai-local

## Original requirement IDs

REQ-AI-LOCAL, REQ-PRIVACY, REQ-INDEPENDENCE, REQ-OSS, REQ-EXTENSIBLE

## User outcome

Owner can run a **local** LLM assistant runtime in an isolated AI lab host without making AI mandatory for the personal desktop, and without putting API keys or family data in git.

## Current verified state

VERIFIED — eval (`M8-ai-smoke.md`); live ISO runtime (`M8-ai-runtime.md`: Ollama active, `/api/tags`, empty model list; personal/family do not import AI). No model pull in smoke.

## Scope

- Isolated `vm-ai` / AI profile (not imported by `personal` / `family`)
- Upstream **Ollama** via NixOS `services.ollama` (ADR-007)
- Listen on localhost only in lab; synthetic prompts only
- Docs: model weights licensing caveats; how to pull a model manually
- Capability seed for discoverability (honest availability — service/CLI, no fake green)
- Eval + live ISO runtime smoke (service up, `ollama list`; **no** model pull in CI)

## Exclusions

- Shipping AI as a required desktop dependency
- Cloud API keys / hosted assistants as the default
- Automatic multi-GB model downloads in automated tests
- Fine-tuning / training on family data
- GPU passthrough verification on physical hardware (document later)

## Dependencies

- M1 bootable OS VERIFIED
- M3 registry available for optional capability seed
- ADR-007 accepted

## Proposed implementation

- `modules/profiles/ai.nix` — enable Ollama localhost; lab data dir
- `machines/vm-ai/` + `machines/vm-ai-iso/`
- `docs/AI.md` — owner runbook
- Flake outputs + `scripts/m8-ai-smoke.sh` + `scripts/qemu-ai-smoke.sh`

## Acceptance criteria

1. `vm-ai` evaluates with `services.ollama.enable`
2. personal/family profiles do not import `profiles/ai.nix`
3. AI.md documents independence + model pull as manual
4. Live smoke: Ollama service/CLI works; production patch/desktop independence negatives
5. Evidence under `tests/evidence/`

## Negative tests

- Stopping Ollama does not affect Plasma config on `vm-dev`
- No AI profile import on personal/family

## Stop conditions

- Do not pull large models in automated smoke
- Do not add cloud API secrets to the repo
