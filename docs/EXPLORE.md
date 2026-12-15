# Explore / developer (M9)

Owner-facing tool profiles for development, astronomy, science helpers, personal knowledge, and learning. They ride on the **personal** desktop (`vm-dev`), not the family profile and not the home-cloud / AI labs.

## Profiles

| Profile | Req | Default packages (lean) |
|---------|-----|-------------------------|
| `developer` | REQ-DEV | neovim, gcc, gnumake, python3, nodejs, ripgrep, fd, jq, direnv |
| `astronomy` | REQ-SPACE | stellarium |
| `science` | REQ-SCIENCE | gnuplot, units |
| `pkm` | REQ-PKM | kdePackages.ghostwriter (markdown; Qt6/Plasma) |
| `learning` | REQ-LEARNING | anki |
| `explore` | (meta) | imports all of the above |

`modules/profiles/personal.nix` imports `explore.nix`. To drop a slice later, stop importing it from `explore.nix` (or import sub-profiles selectively from `personal.nix`).

## Workspaces

M2 already creates empty owner dirs (no family data):

- `~/SovereignHome/Development` — side projects / code
- `~/SovereignHome/Explore` — astronomy / science scratch
- `~/SovereignHome/Projects` — longer-running work

## Independence

- Family (`vm-family`) does **not** import explore profiles.
- Lab / AI / Kernel Lab machines do not need these profiles.
- Desktop remains usable if any explore package is removed.
- No cloud API keys; no automated dataset downloads.

## Capability registry

Seeds (integration level 0) advertise primary GUI apps when present: Stellarium, Ghostwriter, Anki. CLI-only tools stay PATH-discoverable without fake “green” availability.

## Extending

Prefer nixpkgs packages → small module options → Open Source Lab promote path (M4). Heavy stacks (full Octave, ROS, etc.) belong behind an explicit opt-in or Lab, not the default ISO.
