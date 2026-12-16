# M22 — Permanent desktop AI (eval)

**Date:** 2026-12-16  
**SPEC:** SPEC-M22-ai-desktop  
**Status:** VERIFIED (nix eval of NixOS config options)

## Verdict

**VERIFIED** that personal (`vm-dev`) and family (`vm-family`) enable persistent local AI (Ollama). OpenClaw remains documented for desktop install (not packaged). Full toplevel rebuild NOT claimed here (store volume was re-seeded mid-session; option eval is the scoped evidence).

## Evidence fields

| Field | Value |
|-------|--------|
| Revision | dirty working tree (SPEC-M22 + ADR-007 amend + profile imports) |
| Deps | flake.lock; nixpkgs from flake |
| Env | Docker `nixos/nix` on macOS; `sovereign-nix` volume; `--option sandbox false` |
| Test id | M22-ai-desktop-eval |
| Result | pass (options below) |
| Limitations | No OpenClaw binary in image; no model pull; QEMU desktop live ISO not re-smoked this run |

## Results

| Check | Result |
|-------|--------|
| `vm-dev` `sovereign.ai.enable` | `true` |
| `vm-dev` `services.ollama.enable` | `true` |
| `vm-dev` `systemd.services.ollama` wantedBy `multi-user.target` | yes |
| `vm-dev` `/etc/sovereign-home/ai-README.txt` | present |
| `vm-family` `sovereign.ai.enable` | `true` |
| `vm-family` `services.ollama.enable` | `true` |
| `vm-family` `systemd.services.ollama` wantedBy `multi-user.target` | yes |
| `vm-family` `/etc/sovereign-home/ai-README.txt` | present |

Command (abbrev):

```bash
nix eval --impure --expr '… vm-dev/vm-family sovereign.ai + services.ollama …'
```

## OrbStack live check (same day)

| Check | Result |
|-------|--------|
| `orb-vk-install.sh` switch | success; `ollama.service` started |
| `systemctl is-active ollama` on `vk` | active |
| `curl http://127.0.0.1:11434/api/tags` | OK (empty model list) |
| `/etc/sovereign-home/ai-README.txt` | present |

## Notes

- Supersedes M8/M10/M21 product negatives that forbade Ollama on family/personal.
- Historical evidence files kept; product intent is M22.
