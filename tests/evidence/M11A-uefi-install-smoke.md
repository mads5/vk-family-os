# Evidence: M11A UEFI install + persistence

- Status: **VERIFIED**
- Source revision: 717226f
- ISO SHA256: d4e9e7c7b825e6b03a55bd608771750b4ebbb0bdbfe3f165b89f855083b2cd97
- Date (UTC): 2026-12-15T20:16:59Z
- Test id: TEST-M11A-UEFI-INSTALL
- Method: QEMU UEFI HVF, clean qcow2, live ISO `sovereign-install` → `#vm-dev` (USING_SOVEREIGN_INSTALL=1), reboot without ISO, marker persist
- Dependencies: flake-bundle ISO `d4e9e7c7…`; `scripts/qemu-uefi-install-smoke.sh`
- Environment: ARCH=aarch64, MEM=8192, SSH :2231
- Result: INSTALL_OK; SOVEREIGN_INSTALL_OK; M11A_DISK_OK; MARKER_OK
- Known limitations: Calamares GUI not exercised; physical HW not tested; x86_64 UEFI install not run in this evidence (TCG slow)

```
=== M11A UEFI install smoke 2026-12-15T20:12:24Z ===
ARCH=aarch64
ISO=sovereign-home-m1-aarch64.iso
SHA256=d4e9e7c7b825e6b03a55bd608771750b4ebbb0bdbfe3f165b89f855083b2cd97
FLAKE_ATTR=vm-dev
DISK=/Users/veerkalantri/src/sovereign-home/releases/qemu-smoke/m11a-uefi-aarch64.qcow2
REV=717226f
MARKER=sovereign-home-m11a-uefi-20261215T201224Z
=== Phase 1: live UEFI + install ===
LIVE_USER=nixos
uname=aarch64
mkfs.fat 4.2 (2021-01-31)
Discarding device blocks:        0/10354432                 done                            
Creating filesystem with 10354432 4k blocks and 2588672 inodes
Filesystem UUID: 8b513e59-30bb-4c46-a972-9a9624c849d9
Superblock backups stored on blocks: 
	32768, 98304, 163840, 229376, 294912, 819200, 884736, 1605632, 2654208, 
	4096000, 7962624

Allocating group tables:   0/316       done                            
Writing inode tables:   0/316       done                            
Creating journal (65536 blocks): done
Writing superblocks and filesystem accounting information:   0/316       done

USING_SOVEREIGN_INSTALL=1
sovereign-install: flake /etc/sovereign-home/flake#vm-dev → /mnt
building the flake in path:/nix/store/pr9i8242ilv4h7h6fwl5xmrkmp3vrj8g-sovereign-home-flake-stage?lastModified=0&narHash=sha256-UhLjXyYRELhiNpiLmbGg%2BUr%2B1tiqbXkJVrbduGCYCk4%3D...
installing the boot loader...
installation finished!
SOVEREIGN_INSTALL_OK attr=vm-dev
NOTE: Calamares GUI path is separately tracked; this is the supported flake install helper (M11A).
INSTALL_OK
=== Phase 2: boot installed disk (no ISO) ===
hostname=sovereign-vm
aarch64
sovereign-home-m11a-uefi-20261215T201224Z
M11A_DISK_OK
MARKER_OK
```
