# Kernel Lab (M5)

Isolated kernel curiosity. **Production Sovereign Home kernel patch count: zero** (ADR-003).

## Rules

- Experiment only on `nixosConfigurations.vm-klab` (or dedicated hardware later).
- Optional upstream tree: `../linux` relative to this repo — read/build there; **do not** copy OS product files into it.
- Do not set custom `boot.kernelPackages` / patches on `vm-dev`, ISO, family, or home-cloud machines without a new ADR.

## Workflow

1. Ensure `vm-klab` tools evaluate (`.#vm-klab-toplevel`).
2. On the lab host (or with a mounted upstream tree), configure/build upstream kernels using documented upstream make targets.
3. Boot experimental kernels only in QEMU/lab hardware.
4. Discard lab disks when done; never promote a patched kernel to family without ADR + evidence.

## Evaluate / live smoke

```bash
docker run --rm -v "$PWD:/work" -v sovereign-nix:/nix -w /work nixos/nix \
  nix --extra-experimental-features "nix-command flakes" build .#vm-klab-toplevel --option sandbox false

# Build + smoke live klab ISO (QEMU on macOS host; no full kernel compile)
./scripts/build-klab-iso.sh
./scripts/qemu-klab-smoke.sh
```

## Recovery

Rebuild/discard `vm-klab`. Production images remain on distribution kernels.
