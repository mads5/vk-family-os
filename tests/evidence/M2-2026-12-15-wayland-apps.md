# Evidence: M2 Wayland Dolphin/Konsole probe

- Status: **VERIFIED**
- Source revision: `c4ee730`
- ISO SHA256: `d200f277cad2b82dd7fdb0deb523b160fd85afb48ffd4ba6458f0e1ef31cb832`
- Environment: live ISO; `WAYLAND_DISPLAY=wayland-1`; SSH nixos@:2222
- Date (UTC): 2026-12-15T15:42:00Z
- Test id: `TEST-M2-WAYLAND-APPS`

## Results

| Check | Result |
|-------|--------|
| dolphin --version | VERIFIED (`DOLPHIN_OK`, 26.08.3) |
| konsole --version | VERIFIED (`KONSOLE_OK`, 26.08.3) |
| plasmashell + kwin_wayland running | VERIFIED |

## Artifacts

- `releases/qemu-smoke/wayland-apps-results.txt`
