# Open Source Lab (M4)

Disposable evaluation of third-party software. **Not** the family desktop and **not** the home-cloud lab (`vm-lab`).

## Workflow

1. **Discover** — note candidate name, license, upstream URL in a personal scratch note (not family data).
2. **Isolate** — boot/use `nixosConfigurations.vm-oslab` (or a throwaway VM from that config).
3. **Try** — install/run only inside the lab; synthetic test data only.
4. **Promote or remove** — if useful, add a deliberate profile/module + SPEC; otherwise discard the VM disk.

## Commands

```bash
# Evaluate lab closure
docker run --rm -v "$PWD:/work" -v sovereign-nix:/nix -w /work nixos/nix \
  nix --extra-experimental-features "nix-command flakes" build .#vm-oslab-toplevel --option sandbox false

# Build + smoke live oslab ISO (QEMU on macOS host)
./scripts/build-oslab-iso.sh
./scripts/qemu-oslab-smoke.sh
```

## Recovery

Wipe the lab disk/VM. Do not restore lab experiments onto `vm-dev` / family profiles without a SPEC.

## Negatives

- Stopping oslab must not affect Plasma on personal machines (configs are separate).
- Never bind-mount real family media into oslab.
