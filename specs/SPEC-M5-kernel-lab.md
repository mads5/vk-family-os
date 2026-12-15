# SPEC-M5: Kernel Lab

## Specification ID

SPEC-M5-kernel-lab

## Original requirement IDs

REQ-KERNEL-LAB, REQ-INDEPENDENCE

## User outcome

Owner can experiment with upstream Linux kernels in an **isolated** lab VM without patching the production Sovereign Home kernel (production patch count remains **zero**).

## Current verified state

VERIFIED (eval) — `vm-klab-toplevel` builds with stock kernel + build tools; `docs/KERNEL_LAB.md`; evidence `tests/evidence/M4-M5-lab-smoke.md`. Production patch count still zero.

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
- `docs/KERNEL_LAB.md` — how to mount/use upstream tree, boot experimental kernels in QEMU, discard
- Flake `vm-klab-toplevel` + eval smoke

## Acceptance criteria

1. `vm-klab` evaluates with stock distribution kernel
2. KERNEL_LAB.md states production patch count zero + isolation rules
3. Product flake does not set custom kernel patches
4. Evidence under `tests/evidence/`

## Negative tests

- `vm-dev` / ISO configs still use default `boot.kernelPackages` (no lab leakage)

## Stop conditions

- Do not add production kernel patches in this SPEC
