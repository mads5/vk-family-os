# Evidence: M8 AI scaffolding smoke

- Status: **VERIFIED**
- Source revision: e181bca
- Mode: eval
- Date (UTC): 2026-12-15T17:58:07Z
- Test id: TEST-M8-AI-SMOKE
- Known limitations: eval only here; no model pull; runtime is TEST-M8-AI-RUNTIME

```
=== M8 AI smoke 2026-12-15T17:57:55Z ===
REV=e181bca
MODE=eval
HOST_STRUCTURE_OK
warning: Git tree '/work' is dirty
evaluation warning: The option `services.ollama.models' defined in `/nix/store/pd88g49vdp10c8gz5zy422mwp5f5xfcv-source/modules/profiles/ai.nix' has been renamed to `services.ollama.modelsDir'.
these 25 derivations will be built:
  /nix/store/695sfhs13pr8nj2np92z0g7m5qj7rkka-system-path.drv
  /nix/store/g9y3p3il6g3js6750jysrfnn01i7g6x3-dbus-1.drv
  /nix/store/dkc5xs5xzslgxc007h8zn3m2kn9pvca8-X-Restart-Triggers-dbus-broker.drv
  /nix/store/ml2z1n59yg0brx3ad382z5mhx933y550-unit-dbus-broker.service.drv
  /nix/store/0alg43sw8x5az2j4s0skim7r2kxsqr62-user-units.drv
  /nix/store/mypqnprnl8hb8248x75afw5732iip69x-initrd-hostname.drv
  /nix/store/4qrybfqr9y3cz221cf7rr2345c4j5sgc-initrd-linux-6.18.67.drv
  /nix/store/42626h2vapzvngrvs079aliysa0dnaiv-issue.drv
  /nix/store/fpia4agspp4i4sicf7fmwgrpfl2srd86-unit-ollama.service.drv
  /nix/store/gyvk3yghcr9fbn5jibz46nidgf9dhxml-unit-dbus-broker.service.drv
  /nix/store/6b776af7aza9x07gjxrp6050yjcfsz34-X-Restart-Triggers-polkit.drv
  /nix/store/llk12633wsvhib7bj1w2r7blvy45rm7d-unit-polkit.service.drv
  /nix/store/k9cqdicp483kl05xq9pl6pkxvj9qmc5x-nixos-tmpfiles.d.drv
  /nix/store/yipzlwf0a88kp12j3plkj4j3sjmalaq9-tmpfiles.d.drv
  /nix/store/1f5xyn5nwmjshsjcmd2m2ypl7fy7bz5a-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/p3rh142darf74a97z81qv2i68i5bixx4-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/9mrnig37vilg0q965ap8hln3zn135yi8-system-units.drv
  /nix/store/birly818hyin1p58q4r5kp5iv06vbkp3-etc-sovereign-home-ai-README.txt.drv
  /nix/store/f018ipwx8iw2l8jjd25mr0mbdzwnp4ql-etc-hostname.drv
  /nix/store/dawgpssfzzblhawy20l5rycdqppa93xs-string-hosts.drv
  /nix/store/lfn3q0sxcd0zz2n0q0da2ili1lznq5vn-hosts.drv
  /nix/store/aywq73vjrzaqx5q9ppids85qrd05d3nv-etc.drv
  /nix/store/vvcq8x1rmrrqjp0dckql17dwxw1pqmdg-activate.drv
  /nix/store/wq774v1y45wx4r7qygx0v7ff5qn8ilg3-boot.json.drv
  /nix/store/0khi1rqvvxivbsc2awxvvdwk2z7gwwcs-nixos-system-sovereign-ai-sovereign-home-m8-ai.drv
this path will be fetched (16.9 MiB download, 66.2 MiB unpacked):
  /nix/store/d9kblq4xlsmxzaskpzfcgzgillanyyc4-ollama-0.40.17
building '/nix/store/f018ipwx8iw2l8jjd25mr0mbdzwnp4ql-etc-hostname.drv'...
copying path '/nix/store/d9kblq4xlsmxzaskpzfcgzgillanyyc4-ollama-0.40.17' from 'https://cache.nixos.org'...
building '/nix/store/birly818hyin1p58q4r5kp5iv06vbkp3-etc-sovereign-home-ai-README.txt.drv'...
building '/nix/store/42626h2vapzvngrvs079aliysa0dnaiv-issue.drv'...
building '/nix/store/k9cqdicp483kl05xq9pl6pkxvj9qmc5x-nixos-tmpfiles.d.drv'...
building '/nix/store/dawgpssfzzblhawy20l5rycdqppa93xs-string-hosts.drv'...
building '/nix/store/yipzlwf0a88kp12j3plkj4j3sjmalaq9-tmpfiles.d.drv'...
building '/nix/store/lfn3q0sxcd0zz2n0q0da2ili1lznq5vn-hosts.drv'...
building '/nix/store/1f5xyn5nwmjshsjcmd2m2ypl7fy7bz5a-X-Restart-Triggers-systemd-tmpfiles-resetup.drv'...
building '/nix/store/mypqnprnl8hb8248x75afw5732iip69x-initrd-hostname.drv'...
building '/nix/store/p3rh142darf74a97z81qv2i68i5bixx4-unit-systemd-tmpfiles-resetup.service.drv'...
building '/nix/store/4qrybfqr9y3cz221cf7rr2345c4j5sgc-initrd-linux-6.18.67.drv'...
initrd-linux> /bin -> /nix/store/y1mx6hxcyyqsawqxjhgd8qm245d6siw5-initrd-bin-env/bin
initrd-linux> /etc/dbus-1 -> /nix/store/8mblwwarhp7k8znkvkwm6qasba33pdsp-dbus-1
initrd-linux> /etc/group -> /nix/store/ydyj5j23plz1nycnpzk03icfjcjy1grl-initrd-group
initrd-linux> /etc/hostname -> /nix/store/x029fr8ajqdc0q9wknd4rd8ap2v4bvn6-initrd-hostname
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
building '/nix/store/wq774v1y45wx4r7qygx0v7ff5qn8ilg3-boot.json.drv'...
building '/nix/store/695sfhs13pr8nj2np92z0g7m5qj7rkka-system-path.drv'...
system-path> created 7780 symlinks in user environment
system-path> install-info: warning: no info dir entry in `/nix/store/daknpvnhgspp8f7ah7xdv7pdbfc0p2qh-system-path/share/info/gawknotes.info'
building '/nix/store/fpia4agspp4i4sicf7fmwgrpfl2srd86-unit-ollama.service.drv'...
building '/nix/store/6b776af7aza9x07gjxrp6050yjcfsz34-X-Restart-Triggers-polkit.drv'...
building '/nix/store/g9y3p3il6g3js6750jysrfnn01i7g6x3-dbus-1.drv'...
building '/nix/store/llk12633wsvhib7bj1w2r7blvy45rm7d-unit-polkit.service.drv'...
building '/nix/store/dkc5xs5xzslgxc007h8zn3m2kn9pvca8-X-Restart-Triggers-dbus-broker.drv'...
building '/nix/store/gyvk3yghcr9fbn5jibz46nidgf9dhxml-unit-dbus-broker.service.drv'...
building '/nix/store/ml2z1n59yg0brx3ad382z5mhx933y550-unit-dbus-broker.service.drv'...
building '/nix/store/9mrnig37vilg0q965ap8hln3zn135yi8-system-units.drv'...
building '/nix/store/0alg43sw8x5az2j4s0skim7r2kxsqr62-user-units.drv'...
building '/nix/store/aywq73vjrzaqx5q9ppids85qrd05d3nv-etc.drv'...
building '/nix/store/vvcq8x1rmrrqjp0dckql17dwxw1pqmdg-activate.drv'...
building '/nix/store/0khi1rqvvxivbsc2awxvvdwk2z7gwwcs-nixos-system-sovereign-ai-sovereign-home-m8-ai.drv'...
EVAL_OK
```
