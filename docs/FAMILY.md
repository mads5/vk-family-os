# Family desktop (M10)

Simple Plasma experience for non-technical family members on `vm-family`. Independent of owner Lab / home-cloud. Local AI (Ollama) is included as a permanent desktop feature (SPEC-M22).

## What family gets

| Area | Path / app |
|------|------------|
| Home | `~/SovereignHome/` (Files, Photos, Media, Documents, Learning, Help) |
| Local AI | Ollama (`127.0.0.1:11434`); optional OpenClaw via upstream install — see `docs/AI.md` |
| Browser | Firefox |
| Email / calendar / contacts | Thunderbird (+ Merkuro) |
| Office | LibreOffice |
| Video | VLC |
| Music | Elisa |
| Chat | Element |
| Video calls | Jitsi Meet |
| Passwords | KeePassXC |
| Maps | Organic Maps |
| Webcam | Kamoso |
| Printing | CUPS + Print Settings |
| Editor / IDE | VSCodium |
| App store | Plasma Discover (Flatpak / Flathub); games not preinstalled |
| Files | Dolphin |
| Photos | Gwenview |
| Documents | Okular (+ LibreOffice for editing) |
| Offline help | `~/SovereignHome/Help/FAMILY-HELP.txt` (also under `/etc/sovereign-home/`) |

No Lab / Kernel / Infrastructure folders. No wheel (admin) for the `family` user.

## Owner away (~30 days) — design

While the owner is away, family members should:

1. Use the desktop normally (files, browser, photos, media, docs).
2. **Not** apply system updates or rebuild the flake (leave generations alone).
3. **Not** depend on Nextcloud / Immich / Jellyfin / Tailscale — those are optional lab/server services. Local Ollama is on this desktop but optional for daily use (desktop works if it is stopped).
4. Keep irreplaceable originals elsewhere until restore is VERIFIED with real family data (see `docs/RECOVERY.md`).

This meets REQ-OWNER-AWAY as a **usability + recoverability design**, not a timed soak test.

## Trusted technician recovery (offline)

Does **not** require Cursor, cloud, or AI.

1. Physical/console access to the family machine (or QEMU serial/SSH in lab).
2. If the latest VK OS generation fails: reboot → bootloader → pick a **previous generation**.
3. Lab disposable credentials are local-only (`secrets/lab-password` / `VK_LAB_PASSWORD`) — **rotate before any real deployment**.
4. Re-clone this git repo on a builder host and rebuild `.#vm-family-toplevel` / reinstall if the disk is disposable.
5. Do not restore experimental lab cloud volumes onto family as the sole copy of photos.

Full notes: `docs/RECOVERY.md` (Family machine section).

## Independence

- Family desktop must remain usable if lab/home-cloud VMs are powered off, and if local Ollama is stopped.
- Owner personal (`vm-dev`) explore tools are not installed here.
- Stopping family viewer apps does not affect SDDM/Plasma.

## Extending carefully

Prefer promoting tools via Open Source Lab (M4) + a SPEC. Do not dump developer stacks onto the family profile.
