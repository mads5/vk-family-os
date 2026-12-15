# Evidence: M9 explore/dev scaffolding smoke

- Status: **VERIFIED**
- Source revision: e181bca
- Date (UTC): 2026-12-15T18:53:00Z
- Test id: TEST-M9-EXPLORE-SMOKE
- Method: host structure checks + optional Docker `nix build .#vm-dev-toplevel` / family negative
- Environment: macOS host; eval uses `nixos/nix` container + sovereign-nix volume
- Known limitations: no live ISO GUI smoke; family negative is path presence only

```
=== M9 explore smoke 2026-12-15T18:52:51Z ===
REV=e181bca
MODE=eval
HOST_STRUCTURE_OK
warning: Git tree '/work' is dirty
warning: Git tree '/work' is dirty
these 39 derivations will be built:
  /nix/store/462hp1z275ng9548bkll6cmb4bqhln7c-sovereign-family-media.desktop.drv
  /nix/store/bgyikxillvzcyi5babbgcw9w3bvzxf1l-sovereign-family-home.desktop.drv
  /nix/store/bxdh26gw5d122q2an73s5kiwn7dgjwks-sovereign-family-documents.desktop.drv
  /nix/store/ij2hsix4n58gv37x6w8q6giqdhrz6nwp-sovereign-family-files.desktop.drv
  /nix/store/jx897lmlmxwdjj56ish7lyzi4cv3ydwh-sovereign-family-photos.desktop.drv
  /nix/store/mxn0xyywr9ggkivk80v7m8m3xibp375j-sovereign-family-help.desktop.drv
  /nix/store/v783lz1mryb31dzfgz2ygv2kqblcn2nw-sovereign-family-learning.desktop.drv
  /nix/store/arsvbivy1sr8imxwj0dvpad28a4gpbm1-system-path.drv
  /nix/store/lpjl5b9q2p5ava4ldm0ad8zdcs0vhxp7-dbus-1.drv
  /nix/store/81021zia39b2kpfpgy5gp7vmgg5b3vi3-X-Restart-Triggers-dbus-broker.drv
  /nix/store/iw6n7k7mq3kkd7lb0jqk19lka5bn339d-unit-dbus-broker.service.drv
  /nix/store/0fqqy8hszvvad7qsfpgzb8gsyz3pspmx-user-units.drv
  /nix/store/h2cr2xp2ir9x64dnjwq7f84ildfbzzcy-unit-dbus-broker.service.drv
  /nix/store/lgdm3qgy1m6ry0rrgv4kqi8qi4l8h06h-unit-accounts-daemon.service.drv
  /nix/store/55jhj42fmx335dn5pm5r5z1fwd4zqyfq-X-Restart-Triggers-polkit.drv
  /nix/store/p1fyw4bka30ai8jrwh9mbyiprbmysi51-unit-polkit.service.drv
  /nix/store/v9iil5mnk9l60y3zaydssk664dfgqibb-nixos-tmpfiles.d.drv
  /nix/store/v4d419r48i4i4kggjcksci06rd56pchv-tmpfiles.d.drv
  /nix/store/jv4d1yj134r9d11hcc67g5aykq2w5llx-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/rh5xpzwlh5lrcwp6zpaj94bfi9bybw5v-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/22ki7d8ms9ghyk1vsrk69qcnwd44yqhi-system-units.drv
  /nix/store/crd1p9kj8przhddf6h4dcb58mg2yqa5h-issue.drv
  /nix/store/s2s3djwsja15pwmnb6j75l7gvh65ginn-set-environment.drv
  /nix/store/gs5sbgs20izgpjyf93r48v8cyhhqgqf5-etc-zshenv.drv
  /nix/store/4wcc7q0g8r5dymdkfz7gp6977s8ns2j7-string-hosts.drv
  /nix/store/lc677wkd48r6xvfrma467893mhsl1ib5-hosts.drv
  /nix/store/v31jjxw4ppd7lhrysz671rbaykdpgx4i-etc-hostname.drv
  /nix/store/w5hj5wzd7kvglsxpcsc32y9sf9k2s3b3-etc-profile.drv
  /nix/store/xhycllbd4srkpg7n0m7i3jj230nxijv0-etc-sovereign-home-profile-family.drv
  /nix/store/44whlh7a6b2ab0xi400lp5j95w3fmn7w-etc.drv
  /nix/store/6wh87j158wf3ba3712m9c1b3nz06dqng-users-groups.json.drv
  /nix/store/hk5a122x2j7nq0vrb8wy3wdbph5b1lx4-initrd-hostname.drv
  /nix/store/7imd9pby03f0irswchdbhicsrxsnkw8f-initrd-linux-6.18.67.drv
  /nix/store/llsfjz5yg39gv07cwaca7ddlr2pf2rww-boot.json.drv
  /nix/store/hzfl4ifxrpi0v002i69v09svlqlws54b-kactivitymanagerd-statsrc.drv
  /nix/store/z38g88n1m604v4zfbv6kh2jf86y634r8-user-places.xbel.drv
  /nix/store/pdd9d0f1sz36c2v6draa4i3r5ivqh651-activate.drv
  /nix/store/r857h10la184xicx1s7s2srsgbmxkybf-dry-activate.drv
  /nix/store/dqhwaz9965ad3dqz57qk4lzwwrsacljb-nixos-system-sovereign-family-sovereign-home-m2-family.drv
building '/nix/store/v31jjxw4ppd7lhrysz671rbaykdpgx4i-etc-hostname.drv'...
building '/nix/store/ij2hsix4n58gv37x6w8q6giqdhrz6nwp-sovereign-family-files.desktop.drv'...
sovereign-family-files.desktop> /nix/store/qpix7nx8ng8h6w1riz7niclh3ix4c5p6-sovereign-family-files.desktop/share/applications/sovereign-family-files.desktop: hint: value item "FileManager" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: System;FileTools
building '/nix/store/xhycllbd4srkpg7n0m7i3jj230nxijv0-etc-sovereign-home-profile-family.drv'...
building '/nix/store/crd1p9kj8przhddf6h4dcb58mg2yqa5h-issue.drv'...
building '/nix/store/s2s3djwsja15pwmnb6j75l7gvh65ginn-set-environment.drv'...
building '/nix/store/bxdh26gw5d122q2an73s5kiwn7dgjwks-sovereign-family-documents.desktop.drv'...
sovereign-family-documents.desktop> /nix/store/c59px4dg86hvyv5138np0c0fy8bgpqlj-sovereign-family-documents.desktop/share/applications/sovereign-family-documents.desktop: hint: value item "FileManager" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: System;FileTools
building '/nix/store/mxn0xyywr9ggkivk80v7m8m3xibp375j-sovereign-family-help.desktop.drv'...
sovereign-family-help.desktop> /nix/store/nqpcg5ryw4y4298dg172vlm6lnp0g848-sovereign-family-help.desktop/share/applications/sovereign-family-help.desktop: hint: value item "FileManager" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: System;FileTools
building '/nix/store/bgyikxillvzcyi5babbgcw9w3bvzxf1l-sovereign-family-home.desktop.drv'...
sovereign-family-home.desktop> /nix/store/lj0k4wglz6q36yzi7sk02gzrbmxsgi2z-sovereign-family-home.desktop/share/applications/sovereign-family-home.desktop: hint: value item "FileManager" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: System;FileTools
building '/nix/store/v783lz1mryb31dzfgz2ygv2kqblcn2nw-sovereign-family-learning.desktop.drv'...
sovereign-family-learning.desktop> /nix/store/n6x4sp0msja57zlspx70scq3xrgni2qb-sovereign-family-learning.desktop/share/applications/sovereign-family-learning.desktop: hint: value item "FileManager" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: System;FileTools
building '/nix/store/462hp1z275ng9548bkll6cmb4bqhln7c-sovereign-family-media.desktop.drv'...
sovereign-family-media.desktop> /nix/store/hic2kmmk8yf3gnhayvynxqacd8zwbqbj-sovereign-family-media.desktop/share/applications/sovereign-family-media.desktop: hint: value item "FileManager" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: System;FileTools
building '/nix/store/jx897lmlmxwdjj56ish7lyzi4cv3ydwh-sovereign-family-photos.desktop.drv'...
sovereign-family-photos.desktop> /nix/store/nwzps7l11w75fllxxj4mkaz17c9azf9m-sovereign-family-photos.desktop/share/applications/sovereign-family-photos.desktop: hint: value item "FileManager" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: System;FileTools
building '/nix/store/v9iil5mnk9l60y3zaydssk664dfgqibb-nixos-tmpfiles.d.drv'...
building '/nix/store/4wcc7q0g8r5dymdkfz7gp6977s8ns2j7-string-hosts.drv'...
building '/nix/store/v4d419r48i4i4kggjcksci06rd56pchv-tmpfiles.d.drv'...
building '/nix/store/lc677wkd48r6xvfrma467893mhsl1ib5-hosts.drv'...
building '/nix/store/jv4d1yj134r9d11hcc67g5aykq2w5llx-X-Restart-Triggers-systemd-tmpfiles-resetup.drv'...
building '/nix/store/gs5sbgs20izgpjyf93r48v8cyhhqgqf5-etc-zshenv.drv'...
building '/nix/store/rh5xpzwlh5lrcwp6zpaj94bfi9bybw5v-unit-systemd-tmpfiles-resetup.service.drv'...
building '/nix/store/w5hj5wzd7kvglsxpcsc32y9sf9k2s3b3-etc-profile.drv'...
building '/nix/store/arsvbivy1sr8imxwj0dvpad28a4gpbm1-system-path.drv'...
system-path> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/agc38s29z43xbayp3dwxxqks2pwymql2-xwayland-24.1.15/lib/xorg/protocol.txt' and `/nix/store/5m7l6hjpsfbvwi3ja0lzvg3xbn90mdf4-xorg-server-21.1.25/lib/xorg/protocol.txt'
system-path> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/agc38s29z43xbayp3dwxxqks2pwymql2-xwayland-24.1.15/share/man/man1/Xserver.1.gz' and `/nix/store/5m7l6hjpsfbvwi3ja0lzvg3xbn90mdf4-xorg-server-21.1.25/share/man/man1/Xserver.1.gz'
system-path> created 42333 symlinks in user environment
system-path> install-info: warning: no info dir entry in `/nix/store/dgxwf9k5skb2flmx9lkg84wxnvqdk88y-system-path/share/info/gawknotes.info'
system-path> gtk-update-icon-cache: Cache file created successfully.
system-path> gtk-update-icon-cache: Cache file created successfully.
system-path> gtk-update-icon-cache: Cache file created successfully.
system-path> gtk-update-icon-cache: Cache file created successfully.
system-path> gtk-update-icon-cache: Cache file created successfully.
system-path> gtk-update-icon-cache: Cache file created successfully.
building '/nix/store/hk5a122x2j7nq0vrb8wy3wdbph5b1lx4-initrd-hostname.drv'...
building '/nix/store/55jhj42fmx335dn5pm5r5z1fwd4zqyfq-X-Restart-Triggers-polkit.drv'...
building '/nix/store/lpjl5b9q2p5ava4ldm0ad8zdcs0vhxp7-dbus-1.drv'...
building '/nix/store/p1fyw4bka30ai8jrwh9mbyiprbmysi51-unit-polkit.service.drv'...
building '/nix/store/81021zia39b2kpfpgy5gp7vmgg5b3vi3-X-Restart-Triggers-dbus-broker.drv'...
building '/nix/store/lgdm3qgy1m6ry0rrgv4kqi8qi4l8h06h-unit-accounts-daemon.service.drv'...
building '/nix/store/iw6n7k7mq3kkd7lb0jqk19lka5bn339d-unit-dbus-broker.service.drv'...
building '/nix/store/h2cr2xp2ir9x64dnjwq7f84ildfbzzcy-unit-dbus-broker.service.drv'...
building '/nix/store/0fqqy8hszvvad7qsfpgzb8gsyz3pspmx-user-units.drv'...
building '/nix/store/22ki7d8ms9ghyk1vsrk69qcnwd44yqhi-system-units.drv'...
building '/nix/store/7imd9pby03f0irswchdbhicsrxsnkw8f-initrd-linux-6.18.67.drv'...
initrd-linux> /bin -> /nix/store/y1mx6hxcyyqsawqxjhgd8qm245d6siw5-initrd-bin-env/bin
initrd-linux> /etc/dbus-1 -> /nix/store/8mblwwarhp7k8znkvkwm6qasba33pdsp-dbus-1
initrd-linux> /etc/group -> /nix/store/ydyj5j23plz1nycnpzk03icfjcjy1grl-initrd-group
initrd-linux> /etc/hostname -> /nix/store/izq0ai1slzlsdj6xlyvhaaxvd0hwb7mf-initrd-hostname
initrd-linux> /etc/initrd-release -> /nix/store/j7rcw8l2a1mf3dp349k96nps4kmhdrib-initrd-release
initrd-linux> /etc/kbd/keymaps -> /nix/store/32p16s6z13jnr2h5w0s5n7d16124bwkh-console-env/share/keymaps
initrd-linux> /etc/modprobe.d/debian.conf -> /nix/store/3bzf10afmzlbfj9n6b07czp4jw3wsyv4-kmod-debian-aliases.conf-30+20230601-2
initrd-linux> /etc/modprobe.d/nixos.conf -> /nix/store/g8h7j0c7v5bcwlz0rad3jzasa7m1ri8z-etc-modprobe.d-nixos.conf
initrd-linux> /etc/modprobe.d/systemd.conf -> /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/modprobe.d/systemd.conf
initrd-linux> /etc/modprobe.d/ubuntu.conf -> /nix/store/x1avsd1xnz5abhp4swwndpjbs9afrrb4-kmod-blacklist-31+20240202-2ubuntu8/modprobe.conf
initrd-linux> /etc/modules-load.d/nixos.conf -> /nix/store/aadknnh5gm3jl1xisq4bb3fx3ndlh001-initrd-nixos.conf
initrd-linux> /etc/os-release -> /nix/store/j7rcw8l2a1mf3dp349k96nps4kmhdrib-initrd-release
initrd-linux> /etc/passwd -> /nix/store/n3qni9krbssj62y2lja0p9alnz127xla-initrd-passwd
initrd-linux> /etc/shadow -> /nix/store/q23dg8miyrbh7s67zasa6fzfqsig6m6h-initrd-shadow
initrd-linux> /etc/shells -> /nix/store/gq2q32vgc2rixl8ry157rb6xrfhshd56-initrd-shells
initrd-linux> /etc/sysctl.d/nixos.conf -> /nix/store/6cw8h7b1micwx11vn2k1jx9s8avhhbxd-initrd-nixos.conf
initrd-linux> /etc/systemd/system -> /nix/store/s44mc8vyg9s0rrs602z7drhqcbvp9aw5-initrd-units
initrd-linux> /etc/systemd/system.conf -> /nix/store/razrbss4xnlih7bs85bk20kgzx67r838-initrd-system.conf
initrd-linux> /etc/terminfo/l/linux -> /nix/store/3yq0x05jb4vq9mh6b0c9m8g3lgimcv9y-ncurses-6.6/share/terminfo/l/linux
initrd-linux> /etc/terminfo/v/vt100 -> /nix/store/3yq0x05jb4vq9mh6b0c9m8g3lgimcv9y-ncurses-6.6/share/terminfo/v/vt100
initrd-linux> /etc/terminfo/v/vt102 -> /nix/store/3yq0x05jb4vq9mh6b0c9m8g3lgimcv9y-ncurses-6.6/share/terminfo/v/vt102
initrd-linux> /etc/terminfo/v/vt220 -> /nix/store/3yq0x05jb4vq9mh6b0c9m8g3lgimcv9y-ncurses-6.6/share/terminfo/v/vt220
initrd-linux> /etc/udev/rules.d -> /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules
initrd-linux> /etc/vconsole.conf -> /nix/store/88p9jfzs4hj63alc5cf297dskgncdm34-vconsole.conf
initrd-linux> /init -> /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/systemd/systemd
initrd-linux> /lib -> /nix/store/khwga1ggd9qw8994l770wr1a2c5k2vnk-linux-6.18.67-modules-shrunk/lib
initrd-linux> /sbin -> /nix/store/y1mx6hxcyyqsawqxjhgd8qm245d6siw5-initrd-bin-env/sbin
initrd-linux> /usr/bin -> /nix/store/y1mx6hxcyyqsawqxjhgd8qm245d6siw5-initrd-bin-env/bin
initrd-linux> /usr/sbin -> /nix/store/y1mx6hxcyyqsawqxjhgd8qm245d6siw5-initrd-bin-env/sbin
building '/nix/store/44whlh7a6b2ab0xi400lp5j95w3fmn7w-etc.drv'...
building '/nix/store/llsfjz5yg39gv07cwaca7ddlr2pf2rww-boot.json.drv'...
building '/nix/store/hzfl4ifxrpi0v002i69v09svlqlws54b-kactivitymanagerd-statsrc.drv'...
building '/nix/store/z38g88n1m604v4zfbv6kh2jf86y634r8-user-places.xbel.drv'...
building '/nix/store/6wh87j158wf3ba3712m9c1b3nz06dqng-users-groups.json.drv'...
building '/nix/store/pdd9d0f1sz36c2v6draa4i3r5ivqh651-activate.drv'...
building '/nix/store/r857h10la184xicx1s7s2srsgbmxkybf-dry-activate.drv'...
building '/nix/store/dqhwaz9965ad3dqz57qk4lzwwrsacljb-nixos-system-sovereign-family-sovereign-home-m2-family.drv'...
EVAL_OK
```
