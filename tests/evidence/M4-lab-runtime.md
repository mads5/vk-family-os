# Evidence: M4 Open Source Lab runtime

- Status: **VERIFIED**
- Source revision: e181bca
- ISO SHA256: 8d75a7575edfdf0e5bc18e4f6b9690f9b191ca648aacabf52a5015f0568331b0
- Date (UTC): 2026-12-15T17:51:59Z
- Test id: TEST-M4-LAB-RUNTIME
- Method: QEMU HVF boot `sovereign-oslab` live ISO → SSH → tools + synthetic candidate note + desktop negatives
- Environment: QEMU aarch64, 4096M RAM, SSH :2226
- Known limitations: live ISO only (not promote-to-profile automation); no untrusted upstream install

```
=== M4 oslab runtime smoke 2026-12-15T17:51:06Z ===
ISO=sovereign-oslab-aarch64.iso
MEM=4096
REV=e181bca
QEMU up pid=94108
=== isolate workflow checks ===
hostname=sovereign-oslab-live
PRETTY_NAME="NixOS 26.11 (Zokor)"
/run/current-system/sw/bin/git
/run/current-system/sw/bin/curl
/run/current-system/sw/bin/jq
/run/current-system/sw/bin/rg
/run/current-system/sw/bin/fd
/run/current-system/sw/bin/tree
/run/current-system/sw/bin/python3
git version 2.56.1
TRY_OK
OSLAB_RUNTIME_OK
HOST_NEGATIVE_OK
```
