# Evidence: M3 capability registry smoke

- Status: **VERIFIED**
- Source revision: 2bb9d60
- Mode: ssh
- Date (UTC): 2026-12-15T16:07:04Z
- Test id: TEST-M3-CAPABILITY-SMOKE
- Known limitations: launch dry-run only in automated smoke; full gtk-launch needs graphical session

```
=== M3 capability smoke 2026-12-15T16:07:03Z ===
REV=2bb9d60
MODE=ssh
registered	demo-cap	/var/folders/22/5tvd5zwj1r79m108q6gc3sl00000gn/T/tmp3lunt_lw/capabilities/demo-cap.json
unregistered	demo-cap
VALIDATE_OK
/run/current-system/sw/bin/sovereign-cap
dolphin	Dolphin	available	system	level=0
firefox	Firefox	available	system	level=0
konsole	Konsole	available	system	level=0
sovereign-home	Sovereign Home	available	system	level=0
firefox	available	system	/run/current-system/sw/share/applications/firefox.desktop
DRY_RUN	gtk-launch	firefox.desktop
NEGATIVE_OK
M3_SMOKE_OK
d (__main__.ValidateTests.test_seed_manifests_valid) ... ok

----------------------------------------------------------------------
Ran 5 tests in 0.012s

OK
registered	demo-cap	/var/folders/22/5tvd5zwj1r79m108q6gc3sl00000gn/T/tmp3lunt_lw/capabilities/demo-cap.json
unregistered	demo-cap
VALIDATE_OK
Warning: Permanently added '[127.0.0.1]:2222' (ED25519) to the list of known hosts.
/run/current-system/sw/bin/sovereign-cap
dolphin	Dolphin	available	system	level=0
firefox	Firefox	available	system	level=0
konsole	Konsole	available	system	level=0
sovereign-home	Sovereign Home	available	system	level=0
firefox	available	system	/run/current-system/sw/share/applications/firefox.desktop
DRY_RUN	gtk-launch	firefox.desktop
NEGATIVE_OK
M3_SMOKE_OK
```
