# Evidence: M11A install scaffolding smoke

- Status: **VERIFIED** (scaffold / eval only)
- Source revision: b3eaa3b
- Date (UTC): 2026-12-15T19:27:31Z
- Test id: TEST-M11A-INSTALL-SCAFFOLD
- Method: host structure + Docker amd64 `nix build` of `#vm-dev-x86_64` toplevel
- Environment: macOS host; eval uses `nixos/nix` container
- Known limitations: not UEFI install; not Calamares; not physical; ISO rebuild required to ship flake-bundle on media

```
=== M11A install smoke 2026-12-15T19:24:14Z ===
REV=b3eaa3b
MODE=eval
HOST_STRUCTURE_OK
container_arch=x86_64
EVAL_OK
```

Notes:

- Confirms installer module layout + `nixosConfigurations.vm-dev-x86_64` evaluates/builds on x86_64.
- Does **not** close M11A acceptance (clean-disk UEFI install + reboot without media).
