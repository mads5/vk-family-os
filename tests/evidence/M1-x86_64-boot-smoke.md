# Evidence: M1 x86_64 ISO boot smoke

- Status: **VERIFIED**
- Source revision: e181bca
- ISO SHA256: 4cb4f8904bdff80af30d41f9948c16360c5948a64e5ec97fbfeb937dd50a6497
- Date (UTC): 2026-12-15T18:41:16Z
- Test id: TEST-M1-X86-64-BOOT
- Method: QEMU `qemu-system-x86_64` TCG + BIOS CDROM (no EDK2), live ISO auto-boot, SSH password identity (`owner` lab password; `uname -m=x86_64`)
- Environment: macOS Apple Silicon host, TCG (no x86 HVF), 8192M RAM / 6 SMP, SSH :2229
- Known limitations: emulated TCG (slow); Plasma GUI not asserted; serial console silent without `console=ttyS0`; not physical x86 hardware

```
=== M1 x86_64 boot smoke 2026-12-15T18:41:16Z ===
ISO=sovereign-home-m1-x86_64.iso
SHA256=4cb4f8904bdff80af30d41f9948c16360c5948a64e5ec97fbfeb937dd50a6497
MEM=8192
ACCEL=tcg
BOOT=bios-cdrom
REV=e181bca
=== identity ===
Linux
x86_64
6.18.67
sovereign-live
PRETTY_NAME="NixOS 26.11 (Zokor)"
NIXOS_OK
ARCH_OK
X86_BOOT_OK
```
