# Evidence: M11–M16 configuration eval

- Status: **VERIFIED** (eval/toplevel only)
- Source revision: 39bcebb
- Date (UTC): 2026-12-15T20:26:09Z
- Test id: TEST-M11-M16-EVAL
- Method: docker nixos/nix build of vm-dev, vm-family, vm-server, vm-dev-rdp toplevels
- Known limitations: not install; not Tailscale auth; not Calamares; not physical; not phone clients

```
=== M11-M16 eval smoke 2026-12-15T20:25:55Z ===
REV=39bcebb
BUILD vm-dev-toplevel
OK vm-dev-toplevel
BUILD vm-family-toplevel
OK vm-family-toplevel
BUILD vm-server-toplevel
OK vm-server-toplevel
BUILD vm-dev-rdp-toplevel
OK vm-dev-rdp-toplevel
SCAN result-m11m16-vm-dev-toplevel
SCAN result-m11m16-vm-server-toplevel
SCAN result-m11m16-vm-dev-rdp-toplevel
```
