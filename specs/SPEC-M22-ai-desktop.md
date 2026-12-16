# SPEC-M22: Permanent desktop AI (all editions)

## Specification ID

SPEC-M22-ai-desktop

## Original requirement IDs

REQ-AI-LOCAL, REQ-OPENCLAW-DESKTOP, REQ-PRIVACY, REQ-INDEPENDENCE, REQ-OSS, REQ-FAMILY-UX, REQ-OWNER-UX

## User outcome

Every VK OS desktop (owner personal **and** family) ships a **persistent** local AI runtime (Ollama). OpenClaw is documented as an optional agent install on those desktops — not limited to a disposable `vm-ai` lab. Stopping AI must not break ordinary desktop use.

## Scope

- Import and enable `modules/profiles/ai.nix` on `personal` and `family` profiles
- Enable the same on OrbStack guest `machines/orb-vk`
- Amend ADR-007: desktop AI is default; `vm-ai` remains an optional dedicated AI node (not required)
- Update capability seed + help docs for Ollama / OpenClaw on desktop
- Eval evidence: `#vm-dev` / `#vm-family` closures include `services.ollama`
- Manual model pulls only (no multi-GB in automated smoke)
- No API keys or family data in git; synthetic prompts for lab tests

## Exclusions

- Auto-pulling models in CI
- Shipping OpenClaw binaries (still upstream install; not in nixpkgs as a first-class module)
- Cloud API assistants as the default
- Fine-tuning / training on family data
- Claiming OpenClaw GUI E2E VERIFIED without a successful install smoke

## Dependencies

- M8 Ollama module (`profiles/ai.nix`)
- M2 desktop profiles
- ADR-007 amended by this SPEC

## Acceptance

| Check | Evidence bar |
|-------|----------------|
| `sovereign.ai.enable` on personal + family | Eval / module import |
| Ollama unit in `#vm-dev` / `#vm-family` closure | Eval |
| OrbStack guest imports AI profile | Config review + rebuild when host available |
| Docs no longer say “lab only / disposable only” for desktop AI | `docs/AI.md`, ADR-007 |
| Desktop independence: Plasma does not require Ollama up | Design + prior independence pattern |
| OpenClaw path documented for desktop | `docs/AI.md` + `/etc/sovereign-home/ai-README.txt` |

## Risks

- Larger desktop closure / RAM use when Ollama runs
- Model license caveats (open-weight ≠ OSI) — keep `docs/OPEN_SOURCE.md` honest
- OpenClaw upstream packaging may change

## Supersedes

- SPEC-M8 / SPEC-M21 negatives that forbade AI / OpenClaw on personal/family desktops
- M10 eval negative “no ollama on family” for the **product** path (historical evidence kept; status superseded)
