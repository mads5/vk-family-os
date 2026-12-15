# SPEC-M5: Kernel Lab

## Specification ID

SPEC-M5-kernel-lab

## Original requirement IDs

REQ-KERNEL-LAB, REQ-INDEPENDENCE

## User outcome

Owner can experiment with upstream Linux kernels in an **isolated** lab VM without patching the production Sovereign Home kernel (production patch count remains **zero**).

## Current verified state

VERIFIED — eval (`M4-M5-lab-smoke.md`); live ISO runtime (`M5-lab-runtime.md`: stock `uname`, toolchain compile, production kernel overrides absent). Production patch count **0**.

## Scope

- Isolated machine/profile for kernel build/boot experiments
- Document use of optional upstream checkout at `../linux` (read-only relative to product repo; never copy product into it)
- ADR reminder: no production kernel patches without demonstrated need + ADR
- Eval-only smoke for lab machine (full kernel compile is optional / manual)

## Exclusions

- Shipping custom kernels on family machines
- Patching nixpkgs kernel for `vm-dev` / ISOs
- Contaminating `../linux` with sovereign-home files

## Dependencies

- M1 VERIFIED
- ADR-003 kernel policy

## Proposed implementation

- `modules/profiles/kernel-lab.nix` — build tools (gcc, bc, bison, flex, openssl, elfutils, ncurses) only
- `machines/vm-klab/` — disposable aarch64 config, **no** custom `boot.kernelPackages` override by default
- `machines/vm-klab-iso/` — live ISO for QEMU smoke
- `docs/KERNEL_LAB.md` — how to mount/use upstream tree, boot experimental kernels in QEMU, discard
- Flake `vm-klab-toplevel` / `vm-klab-iso` + eval + runtime smoke

## Acceptance criteria

1. `vm-klab` evaluates with stock distribution kernel
2. KERNEL_LAB.md states production patch count zero + isolation rules
3. Product flake does not set custom kernel patches
4. Live ISO boots stock kernel; build tools work; evidence under `tests/evidence/`

## Negative tests

- `vm-dev` / ISO configs still use default `boot.kernelPackages` (no lab leakage)

## Stop conditions

- Do not add production kernel patches in this SPEC
