# VK OS updates (open builds)

## Policy (SPEC-M23)

**Open build channel** = GitHub repo [`mads5/vk-family-os`](https://github.com/mads5/vk-family-os) branch **`main`**.

| Improvement lands… | Then open builds get it by… |
|--------------------|-----------------------------|
| Commit + push to `main` | Flake consumers rebuild from `github:mads5/vk-family-os` |
| Maintainer ships ISO refresh | Rebuild live ISOs from that revision + `scripts/release-manifest.sh` |
| OrbStack guest `vk` | Re-run `scripts/orb-vk-install.sh` after `main` has the change |

Local-only edits are **not** updates until they are on `main`.

## Installed system (owner / trusted tech)

Prefer a git checkout of this repo on the machine (or a builder host), then:

```bash
# From a clone of vk-family-os at the machine's flake attr, e.g. vm-family / vm-dev
sudo vk-os-update
# or:
sudo nixos-rebuild switch --flake .#vm-family
```

Remote flake (no local clone):

```bash
sudo nixos-rebuild switch --flake github:mads5/vk-family-os#vm-family
```

Rollback: reboot → bootloader → previous generation (`docs/RECOVERY.md`).

### Family edition

- **No automatic upgrades** (`system.autoUpgrade` stays off).
- Owner or trusted tech applies updates deliberately.
- After a bad update, pick an older generation at the boot menu.

## Publishing an open-build refresh (maintainers)

```bash
# 1. Land improvements on main (commit + push)
# 2. Optional: rebuild ISOs you care about
./scripts/build-iso.sh
./scripts/build-iso-x86_64.sh   # when needed
# 3. Refresh checksums + MANIFEST (ISOs stay out of git)
./scripts/release-manifest.sh
# 4. One-shot gate + reminders:
./scripts/ship-open-build.sh
```

`ship-open-build.sh` refuses to claim a ship if `main` is dirty or unpushed.

## OrbStack

Do **not** run flake-mode `vk-os-update` against `#vm-dev` inside the guest — that rebuilds a full Plasma edition (many GiB) and is the wrong target for the LXC overlay.

Fast path:

```bash
# On the Mac (repo checkout)
git pull
./scripts/orb-vk-install.sh

# Or inside the guest after the Mac tree is updated / mounted:
sudo vk-os-update          # mode=system → nixos-rebuild switch (/etc/nixos only)
```

## Independence

Updates must not be required for daily desktop use. Stopping mid-update leaves prior generations bootable.
