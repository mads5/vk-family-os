# ADR-003: Production kernel = upstream NixOS kernel, zero patches

## Status

Accepted (2026-12-15)

## Decision

Stable OS uses the NixOS-supported kernel with **production patch count = 0**.
Kernel curiosity is preserved via **Kernel Lab** (M5) in isolated VMs / dedicated hardware.

## Why

Avoids driver/security/update burden that kills long-term family platforms (pre-mortem).

## Production exception policy

Any production patch requires: demonstrated limitation, minimal diff, security review, regression tests, hardware assessment, removal condition, ADR update.
