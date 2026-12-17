# Local AI (M8 → M22 desktop)

Private local LLM runtime for every VK OS desktop. Runtime: **Ollama** (ADR-007, amended SPEC-M22).

## Rules

- **Personal and family** profiles enable `sovereign.ai` by default (persistent — not disposable).
- Optional dedicated host: `nixosConfigurations.vm-ai` / AI live ISO for heavier isolated experiments.
- No API keys or family data in git; synthetic prompts only in automated tests.
- Model weights are often open-weight ≠ OSI open-source — classify before relying on them (`docs/OPEN_SOURCE.md`).
- Stopping Ollama must not break Plasma / ordinary desktop use (REQ-INDEPENDENCE).

## Workflow (any desktop)

1. Confirm Ollama: `systemctl status ollama`, `curl -s http://127.0.0.1:11434/api/tags`.
2. **Manually** pull a small model when desired, e.g. `ollama pull tinyllama` (not part of automated smoke).
3. Try prompts; models persist under the Ollama service account home.
4. Optional: install OpenClaw from upstream on this same desktop (see below).

On-disk help: `/etc/sovereign-home/ai-README.txt`.

## OpenClaw (REQ-OPENCLAW-DESKTOP)

OpenClaw is an optional **personal AI agent**. VK ships a launcher (`vk-openclaw` / Desktop **OpenClaw**) that installs the upstream npm package into `~/.local/share/vk-openclaw` on first run (needs network), then starts the dashboard/CLI — not the marketing site.

```bash
vk-openclaw            # install if needed + dashboard/TUI
vk-openclaw onboard    # provider / daemon setup
vk-openclaw gateway status
```

- Requires Node 24+ (provided by the module).
- Do **not** commit API keys, chat tokens, or family data.
- Prefer synthetic prompts for experiments until you trust the setup.

## Dedicated `vm-ai` (optional)

Still available for disposable or heavy lab disks. Not required for desktop AI after M22.

```bash
# Eval dedicated AI node
docker run --rm -v "$PWD:/work" -v sovereign-nix:/nix -w /work nixos/nix \
  nix --extra-experimental-features "nix-command flakes" build .#vm-ai-toplevel --option sandbox false

# Live ISO smoke (no model pull)
./scripts/build-ai-iso.sh
./scripts/qemu-ai-smoke.sh
```

## Recovery

Stop/disable `ollama` if needed. Desktop remains usable. Clear models under the Ollama service home when you want a clean slate.
