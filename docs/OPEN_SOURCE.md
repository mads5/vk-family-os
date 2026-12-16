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
| AI model weights | Often open-weight ≠ open-source | Classify per model before family use (`docs/AI.md`) |
| Ollama runtime | MIT (upstream) | nixpkgs `services.ollama` on personal/family desktops + optional `vm-ai` (ADR-007 / M22) |
| Stellarium / gnuplot / ghostwriter / Anki | OSI-ish via nixpkgs | M9 personal/explore defaults; verify per-package license before redistribution claims |
| LibreOffice | MPL / LGPL (Document Foundation) | nixpkgs `libreoffice-fresh` on Plasma desktops (M21) |
| VSCodium | MIT (VSCodium) / upstream editor licenses | nixpkgs `vscodium` on Plasma desktops (M21) |
| Flatpak / Flathub apps | Per-app (mixed) | User-installed via Discover; classify before family default |
| OpenClaw | Upstream OSS (verify license at install) | Optional manual install on any desktop (SPEC-M22); not packaged in image yet |
| Thunderbird / VLC / KeePassXC / Element / Jitsi / Organic Maps / Merkuro / Kamoso | OSI-ish via nixpkgs | M21 household essentials; verify per-package before redistribution claims |

Cursor is a **development tool**, not a runtime dependency of the OS.
