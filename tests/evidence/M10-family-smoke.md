# Evidence: M10 family-ready scaffolding smoke

- Status: **VERIFIED**
- Source revision: e181bca
- Date (UTC): 2026-12-15T18:54:41Z
- Test id: TEST-M10-FAMILY-SMOKE
- Method: host structure + optional Docker `nix build .#vm-family-toplevel` (viewers, help, negatives)
- Environment: macOS host; eval uses `nixos/nix` container + sovereign-nix volume
- Known limitations: no live 30-day soak; no real family data restore; GUI Kickoff not clicked

```
=== M10 family smoke 2026-12-15T18:54:35Z ===
REV=e181bca
MODE=eval
HOST_STRUCTURE_OK
warning: Git tree '/work' is dirty
evaluation warning: getExe: Package "kate-26.08.3" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
these 22 derivations will be built:
  /nix/store/laxjbgjqsfwpf2f1wijzpwxsr441xbkp-sovereign-family-guide.desktop.drv
  /nix/store/1cwrymcjd19y6jmb72l5kp1hj54i61dh-system-path.drv
  /nix/store/2mb5cbhbxr20329lwpd7c3h5zzhlx179-dry-activate.drv
  /nix/store/3mrlwl3f2m9322fqybcg4ydwsx8bbivq-dbus-1.drv
  /nix/store/41pkbk8yvcr2m0d2cfhpdx7pn9r22935-systemd-boot.drv
  /nix/store/53dmdnk5hi5dyziijhhxgg9r612mxz6n-etc-sovereign-home-FAMILY-HELP.txt.drv
  /nix/store/dgb4h5vipvdidsbkx3x2gqzs5p1rj37l-X-Restart-Triggers-dbus-broker.drv
  /nix/store/5jv75jk7skza4xzc8m7g4h82h09qw08q-unit-dbus-broker.service.drv
  /nix/store/5ppwxvjbsi3dybd8ihhqwxynv638qsy8-boot.json.drv
  /nix/store/qqsv52q711gqrc1p9dbk5q945kdll4hi-issue.drv
  /nix/store/d8lb3gsl30ppkqg6h3zbjsjig08angaz-X-Restart-Triggers-polkit.drv
  /nix/store/m96d1vidrjgi9bhbi6b6sin6xyp57f04-unit-polkit.service.drv
  /nix/store/y87qqp5sj0cmxb78z6xyyrwpdnrha3sl-unit-accounts-daemon.service.drv
  /nix/store/ssdn181qivwkc048fnff7lrqc4i0h54c-system-units.drv
  /nix/store/cify0sj9nfk2y5gkigz6l9mq0m666iw1-unit-dbus-broker.service.drv
  /nix/store/vb5i8vvg3vgfb2wb673987vfjm72ncgs-user-units.drv
  /nix/store/y3cyfjhs4hcw9m8xkf6kwwf0ylpgww50-etc-sovereign-home-profile-family.drv
  /nix/store/fx59a7ppydv7hrh0g7nnk620j6lp5c11-etc.drv
  /nix/store/yckpmamvxmnp28yvdipb7qgm2rqykj7v-kactivitymanagerd-statsrc.drv
  /nix/store/9c1h2xcxch7775i2kz2hya8dy27fjvr7-activate.drv
  /nix/store/qjdh10cqh9m1w2jz4qbrwvxz9c9i93xw-install-systemd-boot.sh.drv
  /nix/store/ssq9j3zblvzfc28f9yzdkljw9n818d35-nixos-system-sovereign-family-sovereign-home-m10-family.drv
building '/nix/store/5ppwxvjbsi3dybd8ihhqwxynv638qsy8-boot.json.drv'...
building '/nix/store/laxjbgjqsfwpf2f1wijzpwxsr441xbkp-sovereign-family-guide.desktop.drv'...
building '/nix/store/41pkbk8yvcr2m0d2cfhpdx7pn9r22935-systemd-boot.drv'...
systemd-boot> Running phase: patchPhase
systemd-boot> Running phase: updateAutotoolsGnuConfigScriptsPhase
systemd-boot> Running phase: configurePhase
systemd-boot> no configure script, doing nothing
systemd-boot> Running phase: buildPhase
systemd-boot> Running phase: checkPhase
systemd-boot> Running phase: installPhase
systemd-boot> no Makefile or custom installPhase, doing nothing
systemd-boot> Running phase: fixupPhase
systemd-boot> shrinking RPATHs of ELF executables and libraries in /nix/store/rj9p1ijj3l63c6z6m4sz711y5lzvdp4b-systemd-boot
systemd-boot> checking for references to /nix/var/nix/builds/nix-6-358944221/ in /nix/store/rj9p1ijj3l63c6z6m4sz711y5lzvdp4b-systemd-boot...
systemd-boot> patching script interpreter paths in /nix/store/rj9p1ijj3l63c6z6m4sz711y5lzvdp4b-systemd-boot
building '/nix/store/53dmdnk5hi5dyziijhhxgg9r612mxz6n-etc-sovereign-home-FAMILY-HELP.txt.drv'...
building '/nix/store/y3cyfjhs4hcw9m8xkf6kwwf0ylpgww50-etc-sovereign-home-profile-family.drv'...
building '/nix/store/qqsv52q711gqrc1p9dbk5q945kdll4hi-issue.drv'...
building '/nix/store/2mb5cbhbxr20329lwpd7c3h5zzhlx179-dry-activate.drv'...
building '/nix/store/yckpmamvxmnp28yvdipb7qgm2rqykj7v-kactivitymanagerd-statsrc.drv'...
building '/nix/store/1cwrymcjd19y6jmb72l5kp1hj54i61dh-system-path.drv'...
system-path> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/agc38s29z43xbayp3dwxxqks2pwymql2-xwayland-24.1.15/lib/xorg/protocol.txt' and `/nix/store/5m7l6hjpsfbvwi3ja0lzvg3xbn90mdf4-xorg-server-21.1.25/lib/xorg/protocol.txt'
system-path> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/agc38s29z43xbayp3dwxxqks2pwymql2-xwayland-24.1.15/share/man/man1/Xserver.1.gz' and `/nix/store/5m7l6hjpsfbvwi3ja0lzvg3xbn90mdf4-xorg-server-21.1.25/share/man/man1/Xserver.1.gz'
system-path> created 42334 symlinks in user environment
system-path> install-info: warning: no info dir entry in `/nix/store/zfndwwzfx34339idj5fwvja77lmcry36-system-path/share/info/gawknotes.info'
system-path> gtk-update-icon-cache: Cache file created successfully.
system-path> gtk-update-icon-cache: Cache file created successfully.
system-path> gtk-update-icon-cache: Cache file created successfully.
system-path> gtk-update-icon-cache: Cache file created successfully.
system-path> gtk-update-icon-cache: Cache file created successfully.
system-path> gtk-update-icon-cache: Cache file created successfully.
building '/nix/store/qjdh10cqh9m1w2jz4qbrwvxz9c9i93xw-install-systemd-boot.sh.drv'...
building '/nix/store/d8lb3gsl30ppkqg6h3zbjsjig08angaz-X-Restart-Triggers-polkit.drv'...
building '/nix/store/3mrlwl3f2m9322fqybcg4ydwsx8bbivq-dbus-1.drv'...
building '/nix/store/m96d1vidrjgi9bhbi6b6sin6xyp57f04-unit-polkit.service.drv'...
building '/nix/store/y87qqp5sj0cmxb78z6xyyrwpdnrha3sl-unit-accounts-daemon.service.drv'...
building '/nix/store/dgb4h5vipvdidsbkx3x2gqzs5p1rj37l-X-Restart-Triggers-dbus-broker.drv'...
building '/nix/store/5jv75jk7skza4xzc8m7g4h82h09qw08q-unit-dbus-broker.service.drv'...
building '/nix/store/cify0sj9nfk2y5gkigz6l9mq0m666iw1-unit-dbus-broker.service.drv'...
building '/nix/store/ssdn181qivwkc048fnff7lrqc4i0h54c-system-units.drv'...
building '/nix/store/vb5i8vvg3vgfb2wb673987vfjm72ncgs-user-units.drv'...
building '/nix/store/fx59a7ppydv7hrh0g7nnk620j6lp5c11-etc.drv'...
building '/nix/store/9c1h2xcxch7775i2kz2hya8dy27fjvr7-activate.drv'...
building '/nix/store/ssq9j3zblvzfc28f9yzdkljw9n818d35-nixos-system-sovereign-family-sovereign-home-m10-family.drv'...
EVAL_OK
```
