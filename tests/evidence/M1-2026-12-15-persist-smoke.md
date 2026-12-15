# Evidence: M1 installed-disk persistence smoke

- Status: **VERIFIED**
- Source revision: 3cc8bed (+ openssh on vm-dev; uncommitted until checkpoint)
- ISO SHA256: 6dc9b46a9721fe022bc6f0ec33ed72dd301225170f858fdd85046bf02739a276
- Method: CLI `nixos-install --flake #vm-dev` into qcow2; marker write → reboot → read
- Environment: QEMU aarch64 HVF, virtio disk, SSH hostfwd :2223
- Date (UTC): 2026-12-15T14:53:28Z
- Test id: TEST-M1-PERSIST-SMOKE
- Known limitations: not Calamares GUI; not physical disk; builder OrbStack was Stopped during this session

```
=== reverify 2026-12-15T14:51:23Z ===
DISK=/Users/veerkalantri/src/sovereign-home/releases/qemu-smoke/persist-disk.qcow2
MARKER=sovereign-home-m1-persist-reverify-20261215T145123Z
REV=3cc8bed
sovereign-vm
PRETTY_NAME="NixOS 26.11 (Zokor)"
sovereign-home-m1-persist-reverify-20261215T145123Z
MARKER_WRITTEN
=== verify marker ===
sovereign-vm
sovereign-home-m1-persist-reverify-20261215T145123Z
PERSIST_OK
```
