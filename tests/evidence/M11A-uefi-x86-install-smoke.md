# Evidence: M11A x86_64 UEFI install + persistence

- Status: **VERIFIED**
- Source revision: 49484bb
- ISO SHA256: 60ea18e0a9078386530e024026d766e1f187561dea2c9a1fc01b6e09a9b497a8
- Date (UTC): 2026-12-15T22:35:18Z
- Test id: TEST-M11A-UEFI-X86-INSTALL
- Method: QEMU TCG UEFI, clean qcow2, monitor sendkey GRUB, sovereign-install (#vm-dev-x86_64), disk boot without ISO, marker persist
- Environment: ARCH=x86_64, MEM=4096, SSH :2234, accel=tcg
- Known limitations: TCG slow; Calamares GUI not exercised; physical HW not tested; phase-2 SSH key planted post-install (PasswordAuthentication=false)

```
=== M11A UEFI install smoke 2026-12-15T21:42:20Z ===
ARCH=x86_64
ISO=sovereign-home-m1-x86_64.iso
SHA256=60ea18e0a9078386530e024026d766e1f187561dea2c9a1fc01b6e09a9b497a8
FLAKE_ATTR=vm-dev-x86_64
DISK=/Users/veerkalantri/src/sovereign-home/releases/qemu-smoke/m11a-uefi-x86_64.qcow2
REV=49484bb
MARKER=sovereign-home-m11a-uefi-20261215T214212Z
=== Phase 1: live UEFI + install ===
sendkey t (text boot menu)...
sendkey ret (boot Installer)...
LIVE_USER=owner
uname=x86_64
mkfs.fat 4.2 (2021-01-31)
Discarding device blocks:        0/10354432                 done                            
Creating filesystem with 10354432 4k blocks and 2588672 inodes
Filesystem UUID: 7abc2818-5e91-4b00-9891-8c8b4254542f
Superblock backups stored on blocks: 
	32768, 98304, 163840, 229376, 294912, 819200, 884736, 1605632, 2654208, 
	4096000, 7962624

Allocating group tables:   0/316       done                            
Writing inode tables:   0/316       done                            
Creating journal (65536 blocks): done
Writing superblocks and filesystem accounting information:   0/316       done

USING_SOVEREIGN_INSTALL=1
sovereign-install: flake /etc/sovereign-home/flake#vm-dev-x86_64 → /mnt
building the flake in path:/nix/store/c5hjbgl3nh7fvk773xkl47wjilvalwsw-sovereign-home-flake-stage?lastModified=0&narHash=sha256-0HO7ayzRPNcyrwg0dRh1aomQAZ7wQPKcJBLGeaHXpTc%3D...
installing the boot loader...
installation finished!
SOVEREIGN_INSTALL_OK attr=vm-dev-x86_64
NOTE: Calamares GUI path is separately tracked; this is the supported flake install helper (M11A).
INSTALL_OK
=== Phase 2: boot installed disk (no ISO) ===
PLANTED
=== Phase 2 resume 2026-12-15T22:33:03Z marker=sovereign-home-m11a-uefi-20261215T214212Z ===
hostname=sovereign-vm
x86_64
sovereign-home-m11a-uefi-20261215T214212Z
M11A_DISK_OK
MARKER_OK
```
