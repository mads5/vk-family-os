# Local AI lab (M8)

Private local LLM runtime for experiments. **Not** required for the personal desktop (REQ-INDEPENDENCE). Runtime: **Ollama** (ADR-007).

## Rules

- Use `nixosConfigurations.vm-ai` / AI live ISO only until a promote SPEC exists.
- Do **not** import `modules/profiles/ai.nix` into `personal` or `family` by default.
- No API keys or family data in git; synthetic prompts only in lab.
- Model weights are often open-weight ≠ OSI open-source — classify before family use (`docs/OPEN_SOURCE.md`).

## Workflow

1. Evaluate / boot AI lab (`vm-ai` or `./scripts/build-ai-iso.sh` + `./scripts/qemu-ai-smoke.sh`).
2. Confirm Ollama: `systemctl status ollama`, `curl -s http://127.0.0.1:11434/api/tags`.
3. **Manually** pull a small model when desired, e.g. `ollama pull tinyllama` (not part of automated smoke).
4. Try synthetic prompts; discard lab disk when done.
5. Promote only via deliberate profile change + SPEC + evidence.

Models live in the Ollama service account home (NixOS module default). Optional notes staging: `/var/lib/sovereign-home/ai/notes`.

## Commands

```bash
# Eval
docker run --rm -v "$PWD:/work" -v sovereign-nix:/nix -w /work nixos/nix \
  nix --extra-experimental-features "nix-command flakes" build .#vm-ai-toplevel --option sandbox false

# Live ISO smoke (no model pull)
./scripts/build-ai-iso.sh
./scripts/qemu-ai-smoke.sh
```

## Recovery

Stop/disable `ollama`. Wipe `/var/lib/sovereign-home/ai/` on disposable lab disks. Desktop remains usable without AI.
