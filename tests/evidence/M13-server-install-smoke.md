# Evidence: M13 server UEFI install + first-boot

- Status: **VERIFIED**
- Source revision: 39bcebb
- ISO SHA256: d4e9e7c7b825e6b03a55bd608771750b4ebbb0bdbfe3f165b89f855083b2cd97
- Date (UTC): 2026-12-15T20:42:06Z
- Test id: TEST-M13-SERVER-INSTALL
- Method: QEMU UEFI HVF, clean qcow2, install #vm-server, reboot without ISO
- Known limitations: family cloud .ready not enabled in this smoke; Tailscale auth NOT VERIFIED; physical NOT TESTED

```
=== M13 server install smoke 2026-12-15T20:40:13Z ===
ARCH=aarch64 ISO=sovereign-home-m1-aarch64.iso SHA256=d4e9e7c7b825e6b03a55bd608771750b4ebbb0bdbfe3f165b89f855083b2cd97
FLAKE_ATTR=vm-server DISK=/Users/veerkalantri/src/sovereign-home/releases/qemu-smoke/m13-server-aarch64.qcow2 REV=39bcebb
MARKER=sovereign-home-m13-server-20261215T204006Z
Waiting for live...
LIVE_USER=nixos
mkfs.fat 4.2 (2021-01-31)
Discarding device blocks:        0/10354432                 done                            
Creating filesystem with 10354432 4k blocks and 2588672 inodes
Filesystem UUID: 1a031406-d0ed-44b9-ac3a-6ff51dd4e1e7
Superblock backups stored on blocks: 
	32768, 98304, 163840, 229376, 294912, 819200, 884736, 1605632, 2654208, 
	4096000, 7962624

Allocating group tables:   0/316       done                            
Writing inode tables:   0/316       done                            
Creating journal (65536 blocks): done
Writing superblocks and filesystem accounting information:   0/316       done

USING_SOVEREIGN_INSTALL=1
NOTE: flake source forced to 9p hostrepo; ISO bundle may lack vm-server until rebuild
sovereign-install: flake /etc/sovereign-home/flake#vm-server → /mnt
building the flake in path:/mnt-host?lastModified=1797367206&narHash=sha256-VOBZAtoz9kBQotDnG8wyu8hdRxtdMr5T9NgKpO4ep7w%3D...
installing the boot loader...
installation finished!
SOVEREIGN_INSTALL_OK attr=vm-server
NOTE: Calamares GUI path is separately tracked; this is the supported flake install helper (M11A).
INSTALL_OK
=== Phase 2: boot installed server (no ISO) ===
sovereign-server
aarch64
{
  "schema": "sovereign-home.machine-identity/v1",
  "machineId": "ee6729358926481ca5b49cc27b2ab9ed",
  "hostname": "sovereign",
  "edition": "server",
  "profile": "server",
  "firstBootAt": "2026-12-15T20:42:03Z"
}
FIRST_BOOT_OK
MARKER_OK
SERVER_ROOT_OK
TAILSCALED_ENABLED
TAILSCALED_ACTIVE
```
