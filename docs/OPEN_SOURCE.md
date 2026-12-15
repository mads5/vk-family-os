# Open Source Compliance

Prefer OSI-approved open source. Material exceptions require owner approval for stable defaults.

| Component | Classification | Notes |
|-----------|----------------|-------|
| NixOS / nixpkgs | OSI-approved (mixed per-package) | Pin flake inputs |
| Linux kernel (prod) | GPL-2.0 | Upstream via NixOS |
| KDE Plasma | OSI-approved | |
| Firefox | MPL/OSI | |
| Firmware/microcode | Binary firmware / proprietary | Often required for Wi-Fi/CPU; document per machine |
| Tailscale client | BSD-ish client; **hosted control plane** | Hosted dependency exception (M6) |
| AI model weights | Often open-weight ≠ open-source | Classify per model (M8) |

Cursor is a **development tool**, not a runtime dependency of the OS.
