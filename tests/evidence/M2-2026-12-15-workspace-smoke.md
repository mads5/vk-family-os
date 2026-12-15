# Evidence: M2 workspace layout smoke

- Status: **VERIFIED**
- Source revision: `24bdd82` (+ ISO rebuild `e615fa67…`)
- ISO SHA256: `e615fa675ef8c5b446a98dee45af79af507d7aeab279b9670e651c0080e89cbf`
- Environment: QEMU aarch64 live ISO (`qemu-gui-smoke`), SSH `nixos@127.0.0.1:2222`
- Date (UTC): 2026-12-15T15:20:47Z
- Test id: `TEST-M2-WORKSPACE-SMOKE`

## Results

| Check | Result |
|-------|--------|
| Desktop entries `sovereign-*.desktop` in system path | VERIFIED |
| Daily entry Exec → Dolphin `/home/owner/SovereignHome/Daily` | VERIFIED |
| `/home/owner/SovereignHome/{Daily,…,Infrastructure}` | VERIFIED |
| plasmashell + dolphin present | VERIFIED |

## Known limitations

- Verified via SSH/file presence, not Kickoff click-through.
- Live ISO user is `nixos`; workspace dirs owned by `owner` (mode 700 home — inspect with sudo).
- Host smoke scripts required `grep` (no Homebrew `rg` in Terminal PATH).

## Artifacts

- `releases/qemu-smoke/m2-workspace-results.txt`
