# Evidence: M11A Calamares presence probe

- Status: **PARTIAL** (presence only — GUI install NOT TESTED)
- Source revision: 49484bb
- ISO SHA256: d4e9e7c7b825e6b03a55bd608771750b4ebbb0bdbfe3f165b89f855083b2cd97
- Date (UTC): 2026-12-15T21:29:22Z
- Test id: TEST-M11A-CALAMARES-PROBE
- Method: live ISO boot; check calamares + sovereign-install + bridge files
- Known limitations: does not drive Calamares UI or prove flake persistence via GUI

```
=== M11A Calamares probe 2026-12-15T21:28:37Z ===
ISO=sovereign-home-m1-aarch64.iso SHA256=d4e9e7c7b825e6b03a55bd608771750b4ebbb0bdbfe3f165b89f855083b2cd97 REV=49484bb
CALAMARES_BIN_OK
SOVEREIGN_INSTALL_OK
INSTALL_FLAKE_TXT_OK
CALAMARES_TXT_MISSING
BRIDGE_MISSING
/run/current-system/sw/share/applications/calamares.desktop
PROBE_DONE
```
