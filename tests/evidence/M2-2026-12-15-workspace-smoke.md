# Evidence: M2 workspace layout smoke

- Status: **VERIFIED**
- Source revision: c373dfd
- ISO SHA256: `e615fa675ef8c5b446a98dee45af79af507d7aeab279b9670e651c0080e89cbf`
- Environment: live ISO via `qemu-gui-smoke`; SSH `nixos@127.0.0.1:2222`
- Date (UTC): 2026-12-15T15:30:04Z
- Test id: TEST-M2-WORKSPACE-SMOKE
- Known limitations: does not click Kickoff UI; verifies files/dirs only

```
=== M2 workspace smoke 2026-12-15T15:30:04Z ===
REV=c373dfd
=== identity ===
sovereign-live
uid=1000(nixos) gid=100(users) groups=100(users),1(wheel),26(video),57(networkmanager)
HOME=/home/nixos
=== directories ===
DIR_OK Daily
DIR_OK Development
DIR_OK Intelligence
DIR_OK Explore
DIR_OK Projects
DIR_OK Lab
DIR_OK Infrastructure
=== desktop files ===
/run/current-system/sw/share/applications/sovereign-home-root.desktop
/run/current-system/sw/share/applications/sovereign-workspace-daily.desktop
/run/current-system/sw/share/applications/sovereign-workspace-development.desktop
/run/current-system/sw/share/applications/sovereign-workspace-explore.desktop
/run/current-system/sw/share/applications/sovereign-workspace-infrastructure.desktop
/run/current-system/sw/share/applications/sovereign-workspace-intelligence.desktop
/run/current-system/sw/share/applications/sovereign-workspace-lab.desktop
/run/current-system/sw/share/applications/sovereign-workspace-projects.desktop
DESKTOP_OK
NATIVE_OK
```
