# Evidence: M5 Kernel Lab runtime

- Status: **VERIFIED**
- Source revision: e181bca
- ISO SHA256: f4a5f587b161792b0d40a48e048ff81382edaec7eac85038e0ee546afdb09652
- Date (UTC): 2026-12-15T17:55:23Z
- Test id: TEST-M5-LAB-RUNTIME
- Method: QEMU HVF boot `sovereign-klab` live ISO → SSH → stock `uname` + toolchain compile + production-patch negatives
- Environment: QEMU aarch64, 4096M RAM, SSH :2227
- Production kernel patches: **0**
- Known limitations: no full upstream kernel compile in this smoke; `../linux` not mounted

```
=== M5 klab runtime smoke 2026-12-15T17:54:29Z ===
ISO=sovereign-klab-aarch64.iso
MEM=4096
REV=e181bca
QEMU up pid=96577
=== kernel lab checks ===
hostname=sovereign-klab-live
PRETTY_NAME="NixOS 26.11 (Zokor)"
Linux
6.18.67
aarch64
/run/current-system/sw/bin/gcc
/run/current-system/sw/bin/make
/run/current-system/sw/bin/bc
/run/current-system/sw/bin/bison
/run/current-system/sw/bin/flex
/run/current-system/sw/bin/pkg-config
/run/current-system/sw/bin/perl
gcc (GCC) 16.2.0
GNU Make 4.4.1
KLAB_RUNTIME_OK
=== host: production patch count / no lab leakage ===
NO_PROD_KERNEL_OVERRIDE
HOST_NEGATIVE_OK
PRODUCTION_KERNEL_PATCHES=0
```
