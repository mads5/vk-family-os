#!/usr/bin/env bash
# Create a qcow2, boot live ISO once is out of scope for full Calamares.
# Instead: build/run NixOS qemu VM from vm-dev config (installed-style disk) if available.
# M1 persistence smoke: write a marker via SSH on a disposable qcow booted from ISO
# with a writable overlay is complex; this script documents BLOCKED without installer automation.
set -euo pipefail
echo "Installed-disk persistence automation not implemented yet (Calamares GUI)."
echo "Status: BLOCKED — needs either unattended install image or manual install evidence."
exit 2
