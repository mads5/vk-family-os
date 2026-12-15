# Evidence: M2 workspace layout smoke

- Status: **VERIFIED**
- Source revision: `c4ee730` (+ places activation race fix)
- ISO SHA256: `d200f277cad2b82dd7fdb0deb523b160fd85afb48ffd4ba6458f0e1ef31cb832`
- Environment: live ISO QEMU; SSH `nixos@127.0.0.1:2222`
- Date (UTC): 2026-12-15T15:41:44Z
- Test id: `TEST-M2-WORKSPACE-SMOKE`

## Results

| Check | Result |
|-------|--------|
| SovereignHome dirs | VERIFIED |
| `sovereign-*.desktop` | VERIFIED |
| plasmashell + dolphin | VERIFIED |
| Dolphin Places | VERIFIED (`PLACES_OK`) |
| Kickoff favorites seed | VERIFIED (`KICKOFF_SEED_OK`) |

## Known limitations

- Places/Kickoff required a post-boot seed on this ISO due to activation/home race (fixed in tree for next rebuild).
- Kickoff seed is config-file based, not a UI click-through.

## Artifacts

- `releases/qemu-smoke/m2-workspace-results.txt`
