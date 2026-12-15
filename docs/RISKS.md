# Risk Register

| ID | Risk | Impact | Prob. | Mitigation | Status |
|----|------|--------|-------|------------|--------|
| R01 | Scope collapses into Compose/portal | High | Med | M1 boot gate before home cloud | Open |
| R02 | macOS host mistaken for target HW | High | Med | HARDWARE.md roles; provisional VM only | Mitigating |
| R03 | Kernel patch accumulation | High | Low | Production patch count 0; Lab isolated | Design |
| R04 | Untrusted experiment on family data | High | Med | Lab isolation + negative tests (M4) | Deferred |
| R05 | Missing mount writes to root | High | Med | Fail-closed mounts (M6) | Deferred |
| R06 | Backups unrestorable / erasable by prod | High | Med | 3-2-1 + separate backup creds (M6) | Deferred |
| R07 | Fake-green tests | High | Med | Evidence schema + negative tests | Active |
| R08 | Bus factor / owner unavailable | High | Med | FAMILY.md + RECOVERY family section; gen rollback; no auto-upgrade | Mitigating (M10) |
| R09 | Nix/ISO build blocked on Mac | Med | High | Use OrbStack Fedora as Linux builder | Active |
| R10 | Continuous review blocks shipping | Med | Med | Bounded pre-mortem; implement after controls | Active |
| R11 | Proprietary firmware silently expands | Med | Med | OPEN_SOURCE.md exceptions + approval | Active |
| R12 | OrbStack Fedora insufficient RAM for full Plasma ISO build | Med | Med | Start with qemu image / leaner config; raise VM RAM if needed | Open |
| R13 | Calamares install ≠ Sovereign flake persistence | High | High | Document NOT TESTED; prefer sovereign-install until GUI proven | Active |
| R14 | Tailscale auth unfinished → no independent-device access | High | High | Module ready; HUMAN_ACTIONS enrollment required | Active |
| R15 | Physical HW unverified from VM evidence | High | High | PHYSICAL_VALIDATION checklist; no fake PRIMARY support | Active |
| R16 | RDP exposed publicly | High | Low | openFirewall default false; prefer Tailscale only | Mitigating |
