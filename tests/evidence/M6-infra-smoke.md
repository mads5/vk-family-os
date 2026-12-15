# Evidence: M6 private infra smoke

- Status: **VERIFIED**
- Source revision: b4a68e1
- Mode: eval
- Date (UTC): 2026-12-15T16:15:07Z
- Test id: TEST-M6-INFRA-SMOKE
- Known limitations: host mode does not boot lab VM; Tailscale auth not exercised (no secrets); no M7 images pulled

```
=== M6 infra smoke 2026-12-15T16:14:52Z ===
REV=b4a68e1
MODE=eval
=== host structure ===
HOST_STRUCTURE_OK
=== fail-closed semantics (static) ===
FAIL_CLOSED_PATTERN_OK
=== nix eval vm-lab (docker) ===
warning: Git tree '/work' is dirty
these 166 derivations will be built:
  /nix/store/00kxgsf9yi1g18l63pc21ga87vpqp69s-unit-systemd-update-utmp.service.drv
  /nix/store/0cfih1cqsm4vfis92g89dchbhl6xr90s-unit-systemd-boot-random-seed.service.drv
  /nix/store/0hi17cyg3d6xzcgnn9lzk5vmg15am87x-initrd-shadow.drv
  /nix/store/112mc2qidj7aw1dnwx9cz31bhrr0ph5k-unit-systemd-makefs-.service.drv
  /nix/store/1dzm57fcqrd6zh6gmv5mnj2zb9a2f622-unit-systemd-tmpfiles-setup.service.drv
  /nix/store/h71rvxf3dhb4l7l88hhwi2ix916qvd4j-etc-os-release.drv
  /nix/store/iaqw24wcp0zl0c50kjjnvqh5y2mkjk7b-shutdown-ramfs-contents.json.drv
  /nix/store/1mgkbsx02pjhkjzfhi8kj93kk03qgn65-unit-generate-shutdown-ramfs.service.drv
  /nix/store/1p957adpqxcs2nh6yn0cx5vawnap4s62-pam.d.drv
  /nix/store/g200d27l194mfdfynrjkxzgckzvyqjsq-nixos.conf.drv
  /nix/store/2pii438yxff7m5v75g5vkka3landbp0h-X-Restart-Triggers-systemd-modules-load.drv
  /nix/store/2bchqz1sydvw7br28f85f2f32af15f56-unit-systemd-modules-load.service.drv
  /nix/store/zd37jk5x5kn73cnhp99f2j3l1583mnr0-etc-sysctl.d-60-nixos.conf.drv
  /nix/store/2dxfd0h4ripgm1ky95rgx7qxpbka2pfx-X-Restart-Triggers-systemd-sysctl.drv
  /nix/store/7d3dm3y7x9fwzklgrj8g97dhhxj8saph-unit-dbus.service.drv
  /nix/store/ax510076d0ww5vjmbs5cmppkiyf1qlxl-unit-systemd-tmpfiles-setup.service.drv
  /nix/store/y74wx10b7g9vhq3n1jg8sz84p0kilanq-unit-script-nixos-activation-start.drv
  /nix/store/dad1rgh1jiabr95rmhm38qa1d8pkd967-unit-nixos-activation.service.drv
  /nix/store/dx4a8yrdp4k8l0fpy5ks7ryp9w4sznd0-unit-podman.service.drv
  /nix/store/wjjm3dr921sv4vv1k3iz0k87s5j8b5a3-nixos-generate-config.drv
  /nix/store/wy6k9ixy2jy9clxdpgyaj53qiw4zg3l1-sovereign-svc-health.drv
  /nix/store/x3j9nzrbdq69dacsb6zmcncqxvxwnw3s-system-path.drv
  /nix/store/l6mid3l84zvvsr6s76slzr6hgjja79xn-dbus-1.drv
  /nix/store/kwyzf3m67mbhhp6yyx4mkbx7dc7rcgp2-X-Restart-Triggers-dbus-broker.drv
  /nix/store/fpcf2fqphipmymrza94i0qd142pvhr5r-unit-dbus-broker.service.drv
  /nix/store/rx6bsn85yj7c6k7laqgq314k2bhj7dwv-unit-podman.socket.drv
  /nix/store/2na7vrj74x89mrjjvk90v9krlmaaxgm2-user-units.drv
  /nix/store/f0v9advlrya03mssjfjvc6p4lzw1wsdz-firewall-start.drv
  /nix/store/q9mq0ijichi7j1zbjlyjgrzqcph9dg6w-firewall-reload.drv
  /nix/store/2rc6wad0jbhnz3qmlc562vhsqicsvkhl-unit-firewall.service.drv
  /nix/store/f4w2nznwr3lmzrr84krx2kg8z09r2wzy-sshd.conf-settings.drv
  /nix/store/lmggr78r2jg50ca47xq2i9934zxr55bj-sshd.conf-final.drv
  /nix/store/kn4vhqz3qck1l1qlw16g3a6lx0wqxbx8-X-Restart-Triggers-sshd.drv
  /nix/store/2yx1vra1ds6ry9vh6na56i2slp9jvfzz-unit-sshd.service.drv
  /nix/store/2yzs77ac85gwms76jwfvx1d6mfpdcb9x-system-shutdown.drv
  /nix/store/83gsd9l4gdb2iy9by5ji3xxsx2f5zi1h-users-groups.json.drv
  /nix/store/38l7b4h71pj07h63zx917cziqxbbb3d2-dry-activate.drv
  /nix/store/r3blpp80n6x4i8imcxa3dq4isdzxd14p-unit-script-suid-sgid-wrappers-start.drv
  /nix/store/4hqlqw85dqx2z3h7j7f97i9difgyc7bf-unit-suid-sgid-wrappers.service.drv
  /nix/store/4sg9sicy5cz9kx7azicgb9nmm1sn27cv-unit-systemd-journald.service.drv
  /nix/store/4ykpc0fip6wr99frq81gp4bg47zxr3mg-linux-6.18.67-modules.drv
  /nix/store/5cw9268sx6dr2wf5jkb3ghgbchf7vhh8-unit-kmod-static-nodes.service.drv
  /nix/store/5jvybxhmbqcb40knxa6927k7l9iz7rh0-system-generators.drv
  /nix/store/5mam8d0rp7x61p71s8f7d90maa8nb8fa-unit-NetworkManager-dispatcher.service.drv
  /nix/store/5nkg1ln5qrrhiyxwlnzhn6gggswyjcvw-unit-user-.service.drv
  /nix/store/6266hssfw4pdsq5ia8cnvi0iw2d2x60b-etc-polkit-1-rules.d-10-nixos.rules.drv
  /nix/store/6j5s76nlaf7bj395bkx6x3kcahz1bhyp-sovereign-lab-demo-stop.drv
  /nix/store/g6cjknh3mg2k1jl4x23ly2cmn81jx6fg-local-cmds.drv
  /nix/store/6p97airbbafyz686isqyh5kl218snf4q-stage-2-init.sh.drv
  /nix/store/zmzmpfwl468fqnabfkif4593gcv4vzaf-nix.conf.drv
  /nix/store/6yskl7pvhz3lf4sw3wi7yqbgqgivk5dg-X-Restart-Triggers-nix-daemon.drv
  /nix/store/706nsiinp12pwxcq0yjpbn89gfpm6ipw-unit-podman.socket.drv
  /nix/store/f85dfd0d0v1g9r3hpm7y57i92l8jfwx8-set-environment.drv
  /nix/store/72gdaf2mw210azpcxafzzjlxhw9i73f9-etc-profile.drv
  /nix/store/czpn2186gqvmiiv97isafra60h0mjf9b-nixos-tmpfiles.d.drv
  /nix/store/7plxjm17bbwzry3fsmm72a4cj5v75m4d-tmpfiles.d.drv
  /nix/store/820czl40kfcmwk8gpgp0n228x7ba6zwr-extra-udev-rules.drv
  /nix/store/8jbc7q3phmkq6fwym31a2cjzprb159kl-ensure-wrapper-integrity.drv
  /nix/store/8lclkdwsvkahfvkd3j6kw152bn4wvqrh-unit-container-getty-.service.drv
  /nix/store/8szyqvih2ga0pnfmjcv14xrzhg82ad7l-firmware.drv
  /nix/store/8vhhls0yj3d5n5rx7d6yawmyhj7hijvb-unit-systemd-user-sessions.service.drv
  /nix/store/90v71jksnxzah2mf97hq907y76yzwndn-unit-sshd-keygen.service.drv
  /nix/store/977zq8gdm6faaajmg1jnibsjkg7gf875-unit-systemd-localed.service.drv
  /nix/store/9dljbbx291xm077513n74b87q86kq8kp-string-hosts.drv
  /nix/store/l8ybllj7bsl9mh3n0i0n26r77nvc04hb-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/9ilnhbg5fpphx36zs4syjc80f5vrid8y-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/9n7dc61n6z0hhchwx92gb5rdl3l26n9j-unit-systemd-pcrlogin-.service.drv
  /nix/store/aa9p6c3n2zhxa8b5wq67rpkdxy74gjpk-unit-wpa_supplicant.service.drv
  /nix/store/ak4jdgjca6qggqbjkbipqz8s4q2sdm27-unit-nix-optimise.service.drv
  /nix/store/b64qiq5p34zl8hndwpq2494hmapvbv0q-user-generators.drv
  /nix/store/nxfjs3jikjvk3w19nz4bhzx4lrggipb8-initrd-fstab.drv
  /nix/store/bjx31z1h2wyl7c4izicv45zhbrznp6zy-unit-initrd-parse-etc.service.drv
  /nix/store/bmp3a2x7llc357w8rf3cyaifks9lrvrw-unit-logrotate.service.drv
  /nix/store/c4r357fx9y7bcbzd63vgwvm7vqqs4z1n-unit-sleep-actions.service.drv
  /nix/store/cz15z88mq3ch136p1s4wya5is9l8ld4r-unit-initrd-find-nixos-closure.service.drv
  /nix/store/f415p4sfd96z5p1z0a0hdrdsl2y45j5m-unit-modprobe-.service.drv
  /nix/store/jf9awhbsw5cn8amm5d6zyrdzqxib6v19-unit-panic-on-fail.service.drv
  /nix/store/kjw012gqpp32470vw231h1nnsv779xlr-unit-systemd-tmpfiles-setup-sysroot.service.drv
  /nix/store/l5zdzn8wn8lgqh7lvac3jmgfb3zl64hc-unit-dbus.service.drv
  /nix/store/nj0391m0800rh32cch4lqb14pqj0glh3-unit-initrd-switch-root.service.drv
  /nix/store/x1b3vcww086hpnkm8xcsz0021hg999nv-unit-initrd-nixos-activation.service.drv
  /nix/store/c761xi9b87f5y03jb1zyaiyd7yqn2k7b-initrd-units.drv
  /nix/store/c7wgdwn61djvlkb1q95wxycfhm1iz3jj-unit-resolvconf.service.drv
  /nix/store/cn6vgr4j3r7if6f0f3ycmxqrg76w7zi6-unit-network-local-commands.service.drv
  /nix/store/cs4zc14xymikd1ywsml5lb1dzmsjsq9q-unit-systemd-sysctl.service.drv
  /nix/store/d1lf6lz5j2xgqlsfa7j20zjcp58q2gpa-issue.drv
  /nix/store/kmisahppgbzq3sjkp21r5nfzddszsfls-console-env.drv
  /nix/store/fkjq9k4ancy1sd8dr690bcjxhyg68jxz-X-Restart-Triggers-reload-systemd-vconsole-setup.drv
  /nix/store/dar51aivv2dzlynvps7pvrikd4ziscxj-unit-reload-systemd-vconsole-setup.service.drv
  /nix/store/fb4swyvy4zy1nhqdn1li7bpl4ngyqzpf-unit-systemd-journal-flush.service.drv
  /nix/store/fq16gyk6ag9g3zgka2i3kka885yvljsm-unit-systemd-fsck-.service.drv
  /nix/store/fqnrknz8an9zn8nq667bvjwhbjxvqpir-unit-systemd-journald-.service.drv
  /nix/store/q1ymnrjqh4bx3ygidk8w3zdr9z5k0acz-udev-rules.drv
  /nix/store/fxr9dwf3y8dyb07rfryv90d6667iy97x-X-Restart-Triggers-systemd-udevd.drv
  /nix/store/fya4g78dm9vcdscz8aj0s8miwbsq6jgb-check-sshd-config.drv
  /nix/store/g5wwbkpdb5iqpgz93bj4cazr2hbhb5i7-initrd-hostname.drv
  /nix/store/g8gnrxsxckb118mmc6wp92354zkcgvw9-unit-systemd-hostnamed.service.drv
  /nix/store/gkz8jzfbbph27rzk8kjx4ji11404gnkk-unit-prepare-kexec.service.drv
  /nix/store/gm4jyrcsw07x9y468cnx771m5fim2yhh-etc-ssh-ssh_config.drv
  /nix/store/nwhxyyjqd4pqz4xw8nhhfbh6854km23b-initrd-bin-env.drv
  /nix/store/hi3cl2w4dqf88fyijz7fbv1zz9qyxk4a-initrd-udev-rules.drv
  /nix/store/lcgbfzz16q0r7rxmcnyna4hmr5amal1f-initrd-release.drv
  /nix/store/il7ls7k2qln5cyld33lcwb7qzbamw4vj-nuke-refs.drv
  /nix/store/pm487bj9s4wvsl9n10wac6np3rv5j7sp-linux-6.18.67-modules-shrunk.drv
  /nix/store/qnz680kbn6kmxgy0gzjx8w1hvw9s2vf0-initrd-unit-env.drv
  /nix/store/srdx9zp11s0x76rfmrc155pzwr14mv71-initrd-system.conf.drv
  /nix/store/v9dli0v720rqbm3slngqa47s9k4cyvq2-initrd-nixos.conf.drv
  /nix/store/jnb8aq37fkqxd2rw9bp53gphwyvxbxc3-initrd-linux-6.18.67.drv
  /nix/store/hs9r9558c9im3wv8fb9sp3qpdc644bim-etc-zshenv.drv
  /nix/store/j7xazvblgbqsazswm0a4cd527va9f3bg-etc-nix-registry.json.drv
  /nix/store/jazwdg0d7h6ag0kl8c2gmh627m79zw7c-hosts.drv
  /nix/store/jf8pavk4zz8mzk3rlxlw44vpg0bnqr34-fontconfig-etc.drv
  /nix/store/h9vxr1q9061w16hy22nm9k6kaad4krw1-unit-NetworkManager-wait-online.service.drv
  /nix/store/hkjd6g4mj3sadv6z8x4cczjg55n4435l-unit-systemd-random-seed.service.drv
  /nix/store/hllgpdz1h703f6a79cgpyvmg93mcrfiz-unit-nscd.service.drv
  /nix/store/i8cadzl7i86fjgj9rdv1in4cm600s4rv-unit-nix-gc.service.drv
  /nix/store/igcl9jb06wyjl1xjsd361rcprvm1j3ms-unit-systemd-udevd.service.drv
  /nix/store/i94n6vi8glxiwffl6jnqppdz546la0r8-sovereign-lab-demo-start.drv
  /nix/store/ir99w75jkf0mn8agz6amyqsjb3nikma6-unit-sovereign-lab-demo.service.drv
  /nix/store/irrvv3bynfs34ls3bbrfv6jk42ws5s08-unit-systemd-oomd.service.drv
  /nix/store/ixxawb2fpknf5anl8qcr9q00q7s2zfwf-unit-serial-getty-.service.drv
  /nix/store/jlr7hcjm4zbdyhpd89y1ndk4drga6vh0-unit-lastlog2-import.service.drv
  /nix/store/jnynad2i8zr3xncwp9kav3l804rbj2z1-unit-systemd-nspawn-.service.drv
  /nix/store/k0pnagn50srllz9yz62mr9zw3nnckph8-unit-systemd-remount-fs.service.drv
  /nix/store/k5mmgnng2cwg6ss44jsbj4k39s0x9iw7-unit-modprobe-.service.drv
  /nix/store/kqx4852b2gg5g81kj5w3irjnzyrssjx8-unit-systemd-importd.service.drv
  /nix/store/kpmfh0xqbha5a7x4wa1r2lr0lak3s7fm-X-Reload-Triggers-polkit.drv
  /nix/store/qqf05ap04gr5am2lhkaix6c0q06rxfcm-X-Restart-Triggers-polkit.drv
  /nix/store/lh6x4hx1sr0jyalx4cmb5wyrbah6xb3z-unit-polkit.service.drv
  /nix/store/lk1z7xsbdwj0jgf0xkckhy3axlsy9xc9-unit-getty-.service.drv
  /nix/store/mbm2gzd5c6b2z422983z0kv2461sic6w-unit-systemd-logind.service.drv
  /nix/store/n66v1g0gaa1icypppplqlf2k3v49fhq5-unit-getty.target.drv
  /nix/store/pcbk95s6iyz27qrgy6rja2f5lvg93ajb-unit-logrotate-checkconf.service.drv
  /nix/store/pggnmmgspxrkv18fvfwp0cy00d36s6z5-unit-sshd-vsock-.service.drv
  /nix/store/pjscbpynmwg3x9q4bzx3ql8yw0620nvn-unit-podman-prune.service.drv
  /nix/store/q08684b3i2xpgx8hf5cf3c8b204x8gbq-unit-user-runtime-dir-.service.drv
  /nix/store/qzidcs1syxwi6db191d337izggkx1dm6-unit-polkit-agent-helper-.service.drv
  /nix/store/qzycx5jgiwc4nphbyab80ydrx2krvbxs-unit-systemd-backlight-.service.drv
  /nix/store/rqpq2k8ysidslqhigx8lbhdz43zqrn5s-unit-NetworkManager.service.drv
  /nix/store/v4qy1jalmprd4mq212qnrbhaydl7fvwb-unit-ModemManager.service.drv
  /nix/store/vhfdkfyp557c6r3c2vp40ylc2w1ncvps-unit-sshd-.service.drv
  /nix/store/vxwmkgdpvp7ha2li5g94sbnv2m61kbv7-unit-dbus-broker.service.drv
  /nix/store/wfyfks1ykacdyg51p0zmapqv17pzxf6r-unit-systemd-mkswap-.service.drv
  /nix/store/xijcs0h1ksh715wayh6004nha0s9qqyi-unit-nix-daemon.service.drv
  /nix/store/xlr5gddx9aychnpialrchhm9qa5ji52i-unit-podman-prune.timer.drv
  /nix/store/xszvg2mgklzbrqvbw9b4g7qpgdxxlpn4-unit-tailscaled.service.drv
  /nix/store/y8czl0v7rxhjp97r92w9g37r6v19jabs-unit-systemd-pstore.service.drv
  /nix/store/ydqgv4w3qlvy90j8dz9y2x2h7mglfsy0-unit-systemd-timedated.service.drv
  /nix/store/z2xk6584azzac7l0pxy5gkfk8324avhf-unit-post-boot.service.drv
  /nix/store/zcnskzkj09llmbk157jybbp11xgsxjkg-unit-linger-users.service.drv
  /nix/store/zkgxjv91nbi1ifvxjqfjxirkgm5mz42w-unit-systemd-timesyncd.service.drv
  /nix/store/zwmj9pgh9j9hjbrq65n442bsxfw4402g-unit-systemd-bless-boot.service.drv
  /nix/store/kkgbk8kbfggldv8fr6mfr3wfs31s3lc3-system-units.drv
  /nix/store/mwnhn2wjbjmw3ds1nnwgrx1a3dkaa3fz-etc-modprobe.d-firmware.conf.drv
  /nix/store/n07cc8fkl58xfywwbjbj2jb442jvwrbw-etc-systemd-system.conf.drv
  /nix/store/pishyawf1vvim2glqybkzaa5w4wxv7lz-etc-pam-environment.drv
  /nix/store/pnimdwa9pmzsbs9xq014795nx6ax2awf-etc-sovereign-home-lab-README.txt.drv
  /nix/store/rqz3nx2vb1dg7fjh2mc4z9rsx0q1grrb-etc-fstab.drv
  /nix/store/sja4yha102pf9y3cw3m1clw0hh71dsdv-hwdb.bin.drv
  /nix/store/vgf33k3wq99k526d6lnqf6gs18p4rkvs-etc-hostname.drv
  /nix/store/l1s208vgdk363dcsvm7ig1n7gzmihdg1-etc.drv
  /nix/store/la1lbj27f85i2b2dk9cmblsv28zphidl-activate.drv
  /nix/store/v388hk0h4789kf4hrb71i338zj8cf7gz-boot.json.drv
  /nix/store/zjddx1017aji7a08isi77x1758mv8pd6-systemd-boot.drv
  /nix/store/vrdmv4cry62v90ilhpfdysr2lh0a39vz-install-systemd-boot.sh.drv
  /nix/store/gz7rlhqc6j5arw7g4nxm06zfchqra6n7-nixos-system-sovereign-lab-sovereign-home-m6-lab.drv
these 28 paths will be fetched (51.5 MiB download, 176.0 MiB unpacked):
  /nix/store/aixv7rgdi9a94hl207qb7zhg79bx6i0a-aardvark-dns-2.1.0
  /nix/store/pq3rbfxr4wmy3r182gc8y7r34c1vwgq6-catatonit-0.2.1
  /nix/store/2l5imz1f0xjcxhpq32549vasywlq22m6-conmon-2.2.1
  /nix/store/ypvsaqzb4dvsnxq318xcmp4rgr3s3yaz-containers-shortnames-2025.03.19
  /nix/store/xklwyh0qm1rfgb4vgk5mdjggfpaf9pl6-containers.conf
  /nix/store/3isj1zb7jnibphqjvcb4n5y6bg89yrzw-crun-1.31
  /nix/store/izyvlhl44dbg2wri9qnq0qilq3n9sird-fc-00-nixos-cache.conf
  /nix/store/s2ppmihhl9psvzdd278bmbja3nb5fdvx-fc-52-nixos-default-fonts.conf
  /nix/store/3cpn2fdp27j14cgmdj7ps3cj363p0qfc-fc-cache
  /nix/store/0pwia1byr7kw7jsiwvm4xhj2lr26r5sl-fontconfig-conf
  /nix/store/72pfvmz0j5azdp8mmwcm6lmyc6msb4af-fuse-overlayfs-1.18
  /nix/store/i8i35m8i4pp5h88k9f3jq31yxndxcdcl-glibc-locales-2.44-79
  /nix/store/797a51m92sjif1iya3219wlvr2ciyfw5-kmod-31-dev
  /nix/store/q2i2439ih24sn99jhq1h96vgnnckvzks-libkrun-1.19.8
  /nix/store/ysmsg2ndg1ygz1q5fdpz2g4qxr0znrbl-libkrunfw-5.5.0
  /nix/store/2chmbldma6jbbm1pwl1qfd94ifzpxyd8-netavark-2.1.0
  /nix/store/k0zm9b5a2bbkh65i3d2dvg1k65vr2bbj-passt-2026_07_16.090d739
  /nix/store/w6y6mcc4qvj0jwwdhgbzdg72rcvli5x3-podman-6.2.1
  /nix/store/nwhkcd10280i1sr7a8slnmkxrlr3p7b7-podman-6.2.1-man
  /nix/store/mlrlcv6x0gg8vr9nc0g72h379an5pmig-podman-helper-binary-wrapper
  /nix/store/kg5lir1a5nm8n65lmcx3w76xxhl1p194-policy
  /nix/store/5yzlzkbymngphiazr1lrj7xr5fyb8qk0-runc-1.5.3
  /nix/store/c24kkq6mpyzx5s01g5gpsgixj1ws4bna-storage.conf
  /nix/store/mshxnfm6f6rixw2xvb9h9q0ffkwmwwmc-strace-7.3
  /nix/store/ich6nbbvrdqwzlfrpk9ac5b906947qr6-strace-7.3-man
  /nix/store/6d75namj2jbhfqiv4zdphy4kza2g4spa-sudoers
  /nix/store/9qkf4v2a8nl226x2vn1d243sj7mdrxpx-systemd-generator-environment.json
  /nix/store/0xfbndnkgii7iipra3p9gic3404hfcq1-tailscale-1.106.3
building '/nix/store/8jbc7q3phmkq6fwym31a2cjzprb159kl-ensure-wrapper-integrity.drv'...
copying path '/nix/store/ypvsaqzb4dvsnxq318xcmp4rgr3s3yaz-containers-shortnames-2025.03.19' from 'https://cache.nixos.org'...
copying path '/nix/store/xklwyh0qm1rfgb4vgk5mdjggfpaf9pl6-containers.conf' from 'https://cache.nixos.org'...
copying path '/nix/store/i8i35m8i4pp5h88k9f3jq31yxndxcdcl-glibc-locales-2.44-79' from 'https://cache.nixos.org'...
copying path '/nix/store/kg5lir1a5nm8n65lmcx3w76xxhl1p194-policy' from 'https://cache.nixos.org'...
copying path '/nix/store/nwhkcd10280i1sr7a8slnmkxrlr3p7b7-podman-6.2.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/c24kkq6mpyzx5s01g5gpsgixj1ws4bna-storage.conf' from 'https://cache.nixos.org'...
copying path '/nix/store/ich6nbbvrdqwzlfrpk9ac5b906947qr6-strace-7.3-man' from 'https://cache.nixos.org'...
copying path '/nix/store/6d75namj2jbhfqiv4zdphy4kza2g4spa-sudoers' from 'https://cache.nixos.org'...
copying path '/nix/store/mshxnfm6f6rixw2xvb9h9q0ffkwmwwmc-strace-7.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9qkf4v2a8nl226x2vn1d243sj7mdrxpx-systemd-generator-environment.json' from 'https://cache.nixos.org'...
copying path '/nix/store/0xfbndnkgii7iipra3p9gic3404hfcq1-tailscale-1.106.3' from 'https://cache.nixos.org'...
ensure-wrapper-integrity> Checking that Nix store paths of all wrapped programs exist and are ELF executables... OK
ensure-wrapper-integrity> Checking that all capabilities of all wrapped programs are valid... OK
copying path '/nix/store/s2ppmihhl9psvzdd278bmbja3nb5fdvx-fc-52-nixos-default-fonts.conf' from 'https://cache.nixos.org'...
copying path '/nix/store/72pfvmz0j5azdp8mmwcm6lmyc6msb4af-fuse-overlayfs-1.18' from 'https://cache.nixos.org'...
building '/nix/store/n07cc8fkl58xfywwbjbj2jb442jvwrbw-etc-systemd-system.conf.drv'...
copying path '/nix/store/aixv7rgdi9a94hl207qb7zhg79bx6i0a-aardvark-dns-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2l5imz1f0xjcxhpq32549vasywlq22m6-conmon-2.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3cpn2fdp27j14cgmdj7ps3cj363p0qfc-fc-cache' from 'https://cache.nixos.org'...
copying path '/nix/store/5yzlzkbymngphiazr1lrj7xr5fyb8qk0-runc-1.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/k0zm9b5a2bbkh65i3d2dvg1k65vr2bbj-passt-2026_07_16.090d739' from 'https://cache.nixos.org'...
copying path '/nix/store/797a51m92sjif1iya3219wlvr2ciyfw5-kmod-31-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pq3rbfxr4wmy3r182gc8y7r34c1vwgq6-catatonit-0.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2chmbldma6jbbm1pwl1qfd94ifzpxyd8-netavark-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ysmsg2ndg1ygz1q5fdpz2g4qxr0znrbl-libkrunfw-5.5.0' from 'https://cache.nixos.org'...
building '/nix/store/d1lf6lz5j2xgqlsfa7j20zjcp58q2gpa-issue.drv'...
building '/nix/store/zd37jk5x5kn73cnhp99f2j3l1583mnr0-etc-sysctl.d-60-nixos.conf.drv'...
building '/nix/store/8szyqvih2ga0pnfmjcv14xrzhg82ad7l-firmware.drv'...
copying path '/nix/store/izyvlhl44dbg2wri9qnq0qilq3n9sird-fc-00-nixos-cache.conf' from 'https://cache.nixos.org'...
firmware> created 2 symlinks in user environment
building '/nix/store/qzidcs1syxwi6db191d337izggkx1dm6-unit-polkit-agent-helper-.service.drv'...
copying path '/nix/store/0pwia1byr7kw7jsiwvm4xhj2lr26r5sl-fontconfig-conf' from 'https://cache.nixos.org'...
building '/nix/store/dx4a8yrdp4k8l0fpy5ks7ryp9w4sznd0-unit-podman.service.drv'...
building '/nix/store/c7wgdwn61djvlkb1q95wxycfhm1iz3jj-unit-resolvconf.service.drv'...
building '/nix/store/fq16gyk6ag9g3zgka2i3kka885yvljsm-unit-systemd-fsck-.service.drv'...
building '/nix/store/g8gnrxsxckb118mmc6wp92354zkcgvw9-unit-systemd-hostnamed.service.drv'...
building '/nix/store/jf8pavk4zz8mzk3rlxlw44vpg0bnqr34-fontconfig-etc.drv'...
fontconfig-etc> created 1 symlinks in user environment
building '/nix/store/pggnmmgspxrkv18fvfwp0cy00d36s6z5-unit-sshd-vsock-.service.drv'...
building '/nix/store/0cfih1cqsm4vfis92g89dchbhl6xr90s-unit-systemd-boot-random-seed.service.drv'...
building '/nix/store/4ykpc0fip6wr99frq81gp4bg47zxr3mg-linux-6.18.67-modules.drv'...
linux> created 1 symlinks in user environment
linux> kernel version is 6.18.67
building '/nix/store/zwmj9pgh9j9hjbrq65n442bsxfw4402g-unit-systemd-bless-boot.service.drv'...
building '/nix/store/qzycx5jgiwc4nphbyab80ydrx2krvbxs-unit-systemd-backlight-.service.drv'...
building '/nix/store/90v71jksnxzah2mf97hq907y76yzwndn-unit-sshd-keygen.service.drv'...
building '/nix/store/vhfdkfyp557c6r3c2vp40ylc2w1ncvps-unit-sshd-.service.drv'...
building '/nix/store/c4r357fx9y7bcbzd63vgwvm7vqqs4z1n-unit-sleep-actions.service.drv'...
building '/nix/store/ixxawb2fpknf5anl8qcr9q00q7s2zfwf-unit-serial-getty-.service.drv'...
building '/nix/store/g6cjknh3mg2k1jl4x23ly2cmn81jx6fg-local-cmds.drv'...
building '/nix/store/zjddx1017aji7a08isi77x1758mv8pd6-systemd-boot.drv'...
systemd-boot> Running phase: patchPhase
systemd-boot> Running phase: updateAutotoolsGnuConfigScriptsPhase
systemd-boot> Running phase: configurePhase
systemd-boot> no configure script, doing nothing
systemd-boot> Running phase: buildPhase
systemd-boot> Running phase: checkPhase
systemd-boot> Running phase: installPhase
systemd-boot> no Makefile or custom installPhase, doing nothing
systemd-boot> Running phase: fixupPhase
systemd-boot> shrinking RPATHs of ELF executables and libraries in /nix/store/4jj0sc239xhhxj27vrh0zdrhp7230x64-systemd-boot
systemd-boot> checking for references to /nix/var/nix/builds/nix-6-4070682554/ in /nix/store/4jj0sc239xhhxj27vrh0zdrhp7230x64-systemd-boot...
systemd-boot> patching script interpreter paths in /nix/store/4jj0sc239xhhxj27vrh0zdrhp7230x64-systemd-boot
building '/nix/store/6p97airbbafyz686isqyh5kl218snf4q-stage-2-init.sh.drv'...
stage> Running phase: patchPhase
stage> Running phase: updateAutotoolsGnuConfigScriptsPhase
stage> Running phase: configurePhase
stage> no configure script, doing nothing
stage> Running phase: buildPhase
stage> Running phase: checkPhase
stage> Running phase: installPhase
stage> no Makefile or custom installPhase, doing nothing
stage> Running phase: fixupPhase
stage> shrinking RPATHs of ELF executables and libraries in /nix/store/c2g05mdpbq5v03q36cc2wf639wnk0p53-stage-2-init.sh
stage> checking for references to /nix/var/nix/builds/nix-6-4070682555/ in /nix/store/c2g05mdpbq5v03q36cc2wf639wnk0p53-stage-2-init.sh...
stage> patching script interpreter paths in /nix/store/c2g05mdpbq5v03q36cc2wf639wnk0p53-stage-2-init.sh
building '/nix/store/vrdmv4cry62v90ilhpfdysr2lh0a39vz-install-systemd-boot.sh.drv'...
building '/nix/store/pcbk95s6iyz27qrgy6rja2f5lvg93ajb-unit-logrotate-checkconf.service.drv'...
building '/nix/store/bmp3a2x7llc357w8rf3cyaifks9lrvrw-unit-logrotate.service.drv'...
building '/nix/store/f85dfd0d0v1g9r3hpm7y57i92l8jfwx8-set-environment.drv'...
building '/nix/store/g200d27l194mfdfynrjkxzgckzvyqjsq-nixos.conf.drv'...
building '/nix/store/hs9r9558c9im3wv8fb9sp3qpdc644bim-etc-zshenv.drv'...
building '/nix/store/72gdaf2mw210azpcxafzzjlxhw9i73f9-etc-profile.drv'...
building '/nix/store/wjjm3dr921sv4vv1k3iz0k87s5j8b5a3-nixos-generate-config.drv'...
nixos-generate-config> Running phase: patchPhase
nixos-generate-config> Running phase: updateAutotoolsGnuConfigScriptsPhase
nixos-generate-config> Running phase: configurePhase
nixos-generate-config> no configure script, doing nothing
nixos-generate-config> Running phase: buildPhase
nixos-generate-config> Running phase: checkPhase
nixos-generate-config> Running phase: installPhase
nixos-generate-config> no Makefile or custom installPhase, doing nothing
nixos-generate-config> Running phase: fixupPhase
nixos-generate-config> shrinking RPATHs of ELF executables and libraries in /nix/store/14vx6rcric44y5zyjrk2vvr1iicfgdj0-nixos-generate-config
nixos-generate-config> checking for references to /nix/var/nix/builds/nix-6-4070682563/ in /nix/store/14vx6rcric44y5zyjrk2vvr1iicfgdj0-nixos-generate-config...
nixos-generate-config> gzipping man pages under /nix/store/14vx6rcric44y5zyjrk2vvr1iicfgdj0-nixos-generate-config/share/man/
nixos-generate-config> patching script interpreter paths in /nix/store/14vx6rcric44y5zyjrk2vvr1iicfgdj0-nixos-generate-config
building '/nix/store/zmzmpfwl468fqnabfkif4593gcv4vzaf-nix.conf.drv'...
nix.conf> Validating generated nix.conf
building '/nix/store/jf9awhbsw5cn8amm5d6zyrdzqxib6v19-unit-panic-on-fail.service.drv'...
building '/nix/store/f415p4sfd96z5p1z0a0hdrdsl2y45j5m-unit-modprobe-.service.drv'...
building '/nix/store/i8cadzl7i86fjgj9rdv1in4cm600s4rv-unit-nix-gc.service.drv'...
building '/nix/store/ak4jdgjca6qggqbjkbipqz8s4q2sdm27-unit-nix-optimise.service.drv'...
building '/nix/store/k5mmgnng2cwg6ss44jsbj4k39s0x9iw7-unit-modprobe-.service.drv'...
building '/nix/store/cn6vgr4j3r7if6f0f3ycmxqrg76w7zi6-unit-network-local-commands.service.drv'...
building '/nix/store/hllgpdz1h703f6a79cgpyvmg93mcrfiz-unit-nscd.service.drv'...
building '/nix/store/6yskl7pvhz3lf4sw3wi7yqbgqgivk5dg-X-Restart-Triggers-nix-daemon.drv'...
building '/nix/store/2pii438yxff7m5v75g5vkka3landbp0h-X-Restart-Triggers-systemd-modules-load.drv'...
building '/nix/store/xijcs0h1ksh715wayh6004nha0s9qqyi-unit-nix-daemon.service.drv'...
building '/nix/store/2bchqz1sydvw7br28f85f2f32af15f56-unit-systemd-modules-load.service.drv'...
building '/nix/store/977zq8gdm6faaajmg1jnibsjkg7gf875-unit-systemd-localed.service.drv'...
building '/nix/store/mwnhn2wjbjmw3ds1nnwgrx1a3dkaa3fz-etc-modprobe.d-firmware.conf.drv'...
building '/nix/store/aa9p6c3n2zhxa8b5wq67rpkdxy74gjpk-unit-wpa_supplicant.service.drv'...
building '/nix/store/q08684b3i2xpgx8hf5cf3c8b204x8gbq-unit-user-runtime-dir-.service.drv'...
building '/nix/store/xszvg2mgklzbrqvbw9b4g7qpgdxxlpn4-unit-tailscaled.service.drv'...
building '/nix/store/5nkg1ln5qrrhiyxwlnzhn6gggswyjcvw-unit-user-.service.drv'...
building '/nix/store/00kxgsf9yi1g18l63pc21ga87vpqp69s-unit-systemd-update-utmp.service.drv'...
building '/nix/store/8vhhls0yj3d5n5rx7d6yawmyhj7hijvb-unit-systemd-user-sessions.service.drv'...
building '/nix/store/1dzm57fcqrd6zh6gmv5mnj2zb9a2f622-unit-systemd-tmpfiles-setup.service.drv'...
building '/nix/store/ax510076d0ww5vjmbs5cmppkiyf1qlxl-unit-systemd-tmpfiles-setup.service.drv'...
building '/nix/store/kjw012gqpp32470vw231h1nnsv779xlr-unit-systemd-tmpfiles-setup-sysroot.service.drv'...
building '/nix/store/zkgxjv91nbi1ifvxjqfjxirkgm5mz42w-unit-systemd-timesyncd.service.drv'...
building '/nix/store/irrvv3bynfs34ls3bbrfv6jk42ws5s08-unit-systemd-oomd.service.drv'...
building '/nix/store/9n7dc61n6z0hhchwx92gb5rdl3l26n9j-unit-systemd-pcrlogin-.service.drv'...
building '/nix/store/y8czl0v7rxhjp97r92w9g37r6v19jabs-unit-systemd-pstore.service.drv'...
building '/nix/store/ydqgv4w3qlvy90j8dz9y2x2h7mglfsy0-unit-systemd-timedated.service.drv'...
building '/nix/store/k0pnagn50srllz9yz62mr9zw3nnckph8-unit-systemd-remount-fs.service.drv'...
building '/nix/store/hkjd6g4mj3sadv6z8x4cczjg55n4435l-unit-systemd-random-seed.service.drv'...
building '/nix/store/jnynad2i8zr3xncwp9kav3l804rbj2z1-unit-systemd-nspawn-.service.drv'...
building '/nix/store/mbm2gzd5c6b2z422983z0kv2461sic6w-unit-systemd-logind.service.drv'...
building '/nix/store/112mc2qidj7aw1dnwx9cz31bhrr0ph5k-unit-systemd-makefs-.service.drv'...
building '/nix/store/wfyfks1ykacdyg51p0zmapqv17pzxf6r-unit-systemd-mkswap-.service.drv'...
building '/nix/store/fb4swyvy4zy1nhqdn1li7bpl4ngyqzpf-unit-systemd-journal-flush.service.drv'...
building '/nix/store/fqnrknz8an9zn8nq667bvjwhbjxvqpir-unit-systemd-journald-.service.drv'...
building '/nix/store/4sg9sicy5cz9kx7azicgb9nmm1sn27cv-unit-systemd-journald.service.drv'...
building '/nix/store/kqx4852b2gg5g81kj5w3irjnzyrssjx8-unit-systemd-importd.service.drv'...
building '/nix/store/kmisahppgbzq3sjkp21r5nfzddszsfls-console-env.drv'...
console-env> created 331 symlinks in user environment
building '/nix/store/rqz3nx2vb1dg7fjh2mc4z9rsx0q1grrb-etc-fstab.drv'...
building '/nix/store/fkjq9k4ancy1sd8dr690bcjxhyg68jxz-X-Restart-Triggers-reload-systemd-vconsole-setup.drv'...
building '/nix/store/vgf33k3wq99k526d6lnqf6gs18p4rkvs-etc-hostname.drv'...
building '/nix/store/dar51aivv2dzlynvps7pvrikd4ziscxj-unit-reload-systemd-vconsole-setup.service.drv'...
building '/nix/store/j7xazvblgbqsazswm0a4cd527va9f3bg-etc-nix-registry.json.drv'...
building '/nix/store/h71rvxf3dhb4l7l88hhwi2ix916qvd4j-etc-os-release.drv'...
building '/nix/store/pishyawf1vvim2glqybkzaa5w4wxv7lz-etc-pam-environment.drv'...
building '/nix/store/iaqw24wcp0zl0c50kjjnvqh5y2mkjk7b-shutdown-ramfs-contents.json.drv'...
building '/nix/store/6266hssfw4pdsq5ia8cnvi0iw2d2x60b-etc-polkit-1-rules.d-10-nixos.rules.drv'...
building '/nix/store/1mgkbsx02pjhkjzfhi8kj93kk03qgn65-unit-generate-shutdown-ramfs.service.drv'...
building '/nix/store/kpmfh0xqbha5a7x4wa1r2lr0lak3s7fm-X-Reload-Triggers-polkit.drv'...
building '/nix/store/pnimdwa9pmzsbs9xq014795nx6ax2awf-etc-sovereign-home-lab-README.txt.drv'...
building '/nix/store/gm4jyrcsw07x9y468cnx771m5fim2yhh-etc-ssh-ssh_config.drv'...
building '/nix/store/gkz8jzfbbph27rzk8kjx4ji11404gnkk-unit-prepare-kexec.service.drv'...
building '/nix/store/9dljbbx291xm077513n74b87q86kq8kp-string-hosts.drv'...
building '/nix/store/z2xk6584azzac7l0pxy5gkfk8324avhf-unit-post-boot.service.drv'...
building '/nix/store/jazwdg0d7h6ag0kl8c2gmh627m79zw7c-hosts.drv'...
building '/nix/store/czpn2186gqvmiiv97isafra60h0mjf9b-nixos-tmpfiles.d.drv'...
building '/nix/store/820czl40kfcmwk8gpgp0n228x7ba6zwr-extra-udev-rules.drv'...
building '/nix/store/n66v1g0gaa1icypppplqlf2k3v49fhq5-unit-getty.target.drv'...
building '/nix/store/q1ymnrjqh4bx3ygidk8w3zdr9z5k0acz-udev-rules.drv'...
udev-rules> Adding rules for package /nix/store/1q3d7xirp111fhz0znlm16m5bmzcpn2g-ipv6-privacy-extensions.rules
udev-rules> Copying /nix/store/1q3d7xirp111fhz0znlm16m5bmzcpn2g-ipv6-privacy-extensions.rules/etc/udev/rules.d/98-ipv6-privacy-extensions.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/98-ipv6-privacy-extensions.rules
udev-rules> Adding rules for package /nix/store/jnwdvlrypkw27hchbmg2l49kn0qchhmb-ipv6-privacy-extensions.rules
udev-rules> Copying /nix/store/jnwdvlrypkw27hchbmg2l49kn0qchhmb-ipv6-privacy-extensions.rules/etc/udev/rules.d/99-ipv6-privacy-extensions.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/99-ipv6-privacy-extensions.rules
udev-rules> Adding rules for package /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41
udev-rules> Copying /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41/lib/udev/rules.d/10-dm.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/10-dm.rules
udev-rules> Copying /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41/lib/udev/rules.d/11-dm-lvm.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/11-dm-lvm.rules
udev-rules> Copying /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41/lib/udev/rules.d/13-dm-disk.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/13-dm-disk.rules
udev-rules> Copying /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41/lib/udev/rules.d/69-dm-lvm.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/69-dm-lvm.rules
udev-rules> Copying /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41/lib/udev/rules.d/95-dm-notify.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/95-dm-notify.rules
udev-rules> Adding rules for package /nix/store/fcz1b4pgkg4iacy5chx0cdxdyr22xwgb-bcache-tools-1.1
udev-rules> Copying /nix/store/fcz1b4pgkg4iacy5chx0cdxdyr22xwgb-bcache-tools-1.1/lib/udev/rules.d/69-bcache.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/69-bcache.rules
udev-rules> Adding rules for package /nix/store/zvsjjqh93ddjmwlgr1jpcq4vy83f86yd-networkmanager-1.58.1
udev-rules> Copying /nix/store/zvsjjqh93ddjmwlgr1jpcq4vy83f86yd-networkmanager-1.58.1/lib/udev/rules.d/84-nm-drivers.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/84-nm-drivers.rules
udev-rules> Copying /nix/store/zvsjjqh93ddjmwlgr1jpcq4vy83f86yd-networkmanager-1.58.1/lib/udev/rules.d/85-nm-unmanaged.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/85-nm-unmanaged.rules
udev-rules> Copying /nix/store/zvsjjqh93ddjmwlgr1jpcq4vy83f86yd-networkmanager-1.58.1/lib/udev/rules.d/90-nm-thunderbolt.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/90-nm-thunderbolt.rules
udev-rules> Adding rules for package /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-broadmobi-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-broadmobi-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-cellient.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-cellient.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-cinterion-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-cinterion-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-dell-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-dell-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-dlink-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-dlink-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-ericsson-mbm.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-ericsson-mbm.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-fibocom-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-fibocom-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-foxconn-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-foxconn-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-gosuncn-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-gosuncn-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-haier-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-haier-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-huawei-net-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-huawei-net-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-linktop-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-linktop-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-longcheer-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-longcheer-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-mtk-legacy-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-mtk-legacy-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-netprisma-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-netprisma-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-nokia-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-nokia-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-qcom-soc.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-qcom-soc.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-quectel-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-quectel-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-rolling-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-rolling-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-sierra.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-sierra.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-simtech-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-simtech-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-telit-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-telit-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-tplink-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-tplink-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-ublox-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-ublox-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-x22x-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-x22x-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/77-mm-zte-port-types.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/77-mm-zte-port-types.rules
udev-rules> Copying /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2/lib/udev/rules.d/80-mm-candidate.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/80-mm-candidate.rules
udev-rules> Adding rules for package /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/50-udev-default.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/50-udev-default.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-autosuspend.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-autosuspend.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-block.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-block.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-cdrom_id.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-cdrom_id.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-dmi-id.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-dmi-id.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-drm.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-drm.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-evdev.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-evdev.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-fido-id.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-fido-id.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-gpiochip.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-gpiochip.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-infiniband.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-infiniband.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-input-id.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-input-id.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-alsa.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-persistent-alsa.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-hidraw.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-persistent-hidraw.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-input.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-persistent-input.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-media-controller.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-persistent-media-controller.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-storage-mtd.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-persistent-storage-mtd.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-storage-tape.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-persistent-storage-tape.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-storage.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-persistent-storage.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-v4l.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-persistent-v4l.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-sensor.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-sensor.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-serial.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-serial.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-tpm2-id.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/60-tpm2-id.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/64-btrfs.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/64-btrfs.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/65-integration.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/65-integration.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-camera.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/70-camera.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-joystick.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/70-joystick.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-memory.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/70-memory.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-mouse.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/70-mouse.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-power-switch.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/70-power-switch.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-touchpad.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/70-touchpad.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-uaccess.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/70-uaccess.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/71-seat.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/71-seat.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/73-seat-late.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/73-seat-late.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/75-net-description.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/75-net-description.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/75-probe_mtd.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/75-probe_mtd.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/78-sound-card.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/78-sound-card.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/80-drivers.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/80-drivers.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/80-net-setup-link.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/80-net-setup-link.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/81-net-bridge.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/81-net-bridge.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/81-net-dhcp.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/81-net-dhcp.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/82-net-auto-link-local.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/82-net-auto-link-local.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/90-image-dissect.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/90-image-dissect.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/90-iocost.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/90-iocost.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/90-vconsole.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/90-vconsole.rules
udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/99-systemd.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/99-systemd.rules
udev-rules> Adding rules for package /nix/store/ij7jidz187wbbwgh45r8s7zr34i9amq7-extra-udev-rules
udev-rules> Copying /nix/store/ij7jidz187wbbwgh45r8s7zr34i9amq7-extra-udev-rules/etc/udev/rules.d/99-local.rules to /nix/store/zbs43qingi9gi59bh4l7jcisfs40gp1p-udev-rules/99-local.rules
udev-rules> Adding rules for package /nix/store/6vn2vf652d90mf1dniv9s85whck4ybp5-extra-hwdb-file
udev-rules> Checking that all programs called by relative paths in udev rules exist in /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev... OK
udev-rules> Checking that all programs called by absolute paths in udev rules exist... OK
udev-rules> Verifying udev rules using udevadm verify...
udev-rules> 
udev-rules> 85 udev rules files have been checked.
udev-rules>   Success: 85
udev-rules>   Fail:    0
udev-rules> OK
building '/nix/store/sja4yha102pf9y3cw3m1clw0hh71dsdv-hwdb.bin.drv'...
hwdb.bin> Adding hwdb files for package /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2
hwdb.bin> Adding hwdb files for package /nix/store/1q3d7xirp111fhz0znlm16m5bmzcpn2g-ipv6-privacy-extensions.rules
hwdb.bin> Adding hwdb files for package /nix/store/jnwdvlrypkw27hchbmg2l49kn0qchhmb-ipv6-privacy-extensions.rules
hwdb.bin> Adding hwdb files for package /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41
hwdb.bin> Adding hwdb files for package /nix/store/fcz1b4pgkg4iacy5chx0cdxdyr22xwgb-bcache-tools-1.1
hwdb.bin> Adding hwdb files for package /nix/store/zvsjjqh93ddjmwlgr1jpcq4vy83f86yd-networkmanager-1.58.1
hwdb.bin> Adding hwdb files for package /nix/store/jshq7ddzpy090b56wrc90lzarq7bdadf-modemmanager-1.24.2
hwdb.bin> Adding hwdb files for package /nix/store/ij7jidz187wbbwgh45r8s7zr34i9amq7-extra-udev-rules
hwdb.bin> Adding hwdb files for package /nix/store/6vn2vf652d90mf1dniv9s85whck4ybp5-extra-hwdb-file
hwdb.bin> Generating hwdb database...
hwdb.bin> 
building '/nix/store/fxr9dwf3y8dyb07rfryv90d6667iy97x-X-Restart-Triggers-systemd-udevd.drv'...
building '/nix/store/xlr5gddx9aychnpialrchhm9qa5ji52i-unit-podman-prune.timer.drv'...
building '/nix/store/igcl9jb06wyjl1xjsd361rcprvm1j3ms-unit-systemd-udevd.service.drv'...
building '/nix/store/706nsiinp12pwxcq0yjpbn89gfpm6ipw-unit-podman.socket.drv'...
building '/nix/store/rx6bsn85yj7c6k7laqgq314k2bhj7dwv-unit-podman.socket.drv'...
building '/nix/store/f0v9advlrya03mssjfjvc6p4lzw1wsdz-firewall-start.drv'...
building '/nix/store/i94n6vi8glxiwffl6jnqppdz546la0r8-sovereign-lab-demo-start.drv'...
building '/nix/store/q9mq0ijichi7j1zbjlyjgrzqcph9dg6w-firewall-reload.drv'...
building '/nix/store/6j5s76nlaf7bj395bkx6x3kcahz1bhyp-sovereign-lab-demo-stop.drv'...
building '/nix/store/2rc6wad0jbhnz3qmlc562vhsqicsvkhl-unit-firewall.service.drv'...
building '/nix/store/ir99w75jkf0mn8agz6amyqsjb3nikma6-unit-sovereign-lab-demo.service.drv'...
building '/nix/store/y74wx10b7g9vhq3n1jg8sz84p0kilanq-unit-script-nixos-activation-start.drv'...
building '/nix/store/r3blpp80n6x4i8imcxa3dq4isdzxd14p-unit-script-suid-sgid-wrappers-start.drv'...
building '/nix/store/dad1rgh1jiabr95rmhm38qa1d8pkd967-unit-nixos-activation.service.drv'...
building '/nix/store/4hqlqw85dqx2z3h7j7f97i9difgyc7bf-unit-suid-sgid-wrappers.service.drv'...
building '/nix/store/qnz680kbn6kmxgy0gzjx8w1hvw9s2vf0-initrd-unit-env.drv'...
initrd-unit-env> created 0 symlinks in user environment
building '/nix/store/f4w2nznwr3lmzrr84krx2kg8z09r2wzy-sshd.conf-settings.drv'...
building '/nix/store/lcgbfzz16q0r7rxmcnyna4hmr5amal1f-initrd-release.drv'...
building '/nix/store/lmggr78r2jg50ca47xq2i9934zxr55bj-sshd.conf-final.drv'...
building '/nix/store/83gsd9l4gdb2iy9by5ji3xxsx2f5zi1h-users-groups.json.drv'...
building '/nix/store/fya4g78dm9vcdscz8aj0s8miwbsq6jgb-check-sshd-config.drv'...
building '/nix/store/38l7b4h71pj07h63zx917cziqxbbb3d2-dry-activate.drv'...
building '/nix/store/kn4vhqz3qck1l1qlw16g3a6lx0wqxbx8-X-Restart-Triggers-sshd.drv'...
building '/nix/store/0hi17cyg3d6xzcgnn9lzk5vmg15am87x-initrd-shadow.drv'...
building '/nix/store/2yx1vra1ds6ry9vh6na56i2slp9jvfzz-unit-sshd.service.drv'...
building '/nix/store/v9dli0v720rqbm3slngqa47s9k4cyvq2-initrd-nixos.conf.drv'...
building '/nix/store/zcnskzkj09llmbk157jybbp11xgsxjkg-unit-linger-users.service.drv'...
building '/nix/store/1p957adpqxcs2nh6yn0cx5vawnap4s62-pam.d.drv'...
building '/nix/store/wy6k9ixy2jy9clxdpgyaj53qiw4zg3l1-sovereign-svc-health.drv'...
building '/nix/store/jlr7hcjm4zbdyhpd89y1ndk4drga6vh0-unit-lastlog2-import.service.drv'...
building '/nix/store/5cw9268sx6dr2wf5jkb3ghgbchf7vhh8-unit-kmod-static-nodes.service.drv'...
building '/nix/store/nj0391m0800rh32cch4lqb14pqj0glh3-unit-initrd-switch-root.service.drv'...
building '/nix/store/7d3dm3y7x9fwzklgrj8g97dhhxj8saph-unit-dbus.service.drv'...
building '/nix/store/8lclkdwsvkahfvkd3j6kw152bn4wvqrh-unit-container-getty-.service.drv'...
building '/nix/store/rqpq2k8ysidslqhigx8lbhdz43zqrn5s-unit-NetworkManager.service.drv'...
building '/nix/store/h9vxr1q9061w16hy22nm9k6kaad4krw1-unit-NetworkManager-wait-online.service.drv'...
building '/nix/store/nxfjs3jikjvk3w19nz4bhzx4lrggipb8-initrd-fstab.drv'...
building '/nix/store/g5wwbkpdb5iqpgz93bj4cazr2hbhb5i7-initrd-hostname.drv'...
building '/nix/store/bjx31z1h2wyl7c4izicv45zhbrznp6zy-unit-initrd-parse-etc.service.drv'...
building '/nix/store/srdx9zp11s0x76rfmrc155pzwr14mv71-initrd-system.conf.drv'...
building '/nix/store/nwhxyyjqd4pqz4xw8nhhfbh6854km23b-initrd-bin-env.drv'...
initrd-bin-env> created 370 symlinks in user environment
building '/nix/store/l5zdzn8wn8lgqh7lvac3jmgfb3zl64hc-unit-dbus.service.drv'...
building '/nix/store/hi3cl2w4dqf88fyijz7fbv1zz9qyxk4a-initrd-udev-rules.drv'...
initrd-udev-rules> Adding rules for package /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41
initrd-udev-rules> Copying /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41/lib/udev/rules.d/10-dm.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/10-dm.rules
initrd-udev-rules> Copying /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41/lib/udev/rules.d/11-dm-lvm.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/11-dm-lvm.rules
initrd-udev-rules> Copying /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41/lib/udev/rules.d/13-dm-disk.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/13-dm-disk.rules
initrd-udev-rules> Copying /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41/lib/udev/rules.d/69-dm-lvm.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/69-dm-lvm.rules
initrd-udev-rules> Copying /nix/store/lyr6ml9nnpc5q8yrhypvha78r0722vv6-lvm2-2.03.41/lib/udev/rules.d/95-dm-notify.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/95-dm-notify.rules
initrd-udev-rules> Adding rules for package /nix/store/fcz1b4pgkg4iacy5chx0cdxdyr22xwgb-bcache-tools-1.1
initrd-udev-rules> Copying /nix/store/fcz1b4pgkg4iacy5chx0cdxdyr22xwgb-bcache-tools-1.1/lib/udev/rules.d/69-bcache.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/69-bcache.rules
initrd-udev-rules> Adding rules for package /nix/store/ky52r4jribc8skqcjffj4n5vcbc3gpir-udev-fido2
initrd-udev-rules> Copying /nix/store/ky52r4jribc8skqcjffj4n5vcbc3gpir-udev-fido2/lib/udev/rules.d/60-fido-id.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-fido-id.rules
initrd-udev-rules> Adding rules for package /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/50-udev-default.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/50-udev-default.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-autosuspend.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-autosuspend.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-block.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-block.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-cdrom_id.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-cdrom_id.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-dmi-id.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-dmi-id.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-drm.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-drm.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-evdev.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-evdev.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-fido-id.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-fido-id.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-gpiochip.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-gpiochip.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-infiniband.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-infiniband.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-input-id.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-input-id.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-alsa.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-persistent-alsa.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-hidraw.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-persistent-hidraw.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-input.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-persistent-input.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-media-controller.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-persistent-media-controller.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-storage-mtd.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-persistent-storage-mtd.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-storage-tape.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-persistent-storage-tape.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-storage.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-persistent-storage.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-persistent-v4l.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-persistent-v4l.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-sensor.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-sensor.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-serial.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-serial.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/60-tpm2-id.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/60-tpm2-id.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/64-btrfs.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/64-btrfs.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/65-integration.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/65-integration.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-camera.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/70-camera.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-joystick.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/70-joystick.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-memory.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/70-memory.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-mouse.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/70-mouse.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-power-switch.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/70-power-switch.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-touchpad.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/70-touchpad.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/70-uaccess.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/70-uaccess.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/71-seat.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/71-seat.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/73-seat-late.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/73-seat-late.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/75-net-description.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/75-net-description.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/75-probe_mtd.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/75-probe_mtd.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/78-sound-card.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/78-sound-card.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/80-drivers.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/80-drivers.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/80-net-setup-link.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/80-net-setup-link.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/81-net-bridge.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/81-net-bridge.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/81-net-dhcp.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/81-net-dhcp.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/82-net-auto-link-local.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/82-net-auto-link-local.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/90-image-dissect.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/90-image-dissect.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/90-iocost.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/90-iocost.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/90-vconsole.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/90-vconsole.rules
initrd-udev-rules> Copying /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev/rules.d/99-systemd.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/99-systemd.rules
initrd-udev-rules> Adding rules for package /nix/store/z6j84mmi4rd2wjinn6wzvxk88792r8fa-initrd-udev-rules
initrd-udev-rules> Copying /nix/store/z6j84mmi4rd2wjinn6wzvxk88792r8fa-initrd-udev-rules/etc/udev/rules.d/99-local.rules to /nix/store/gardmlrjgj8xh7nbhdj0nkgq6pgy5z2w-initrd-udev-rules/99-local.rules
initrd-udev-rules> Checking that all programs called by relative paths in udev rules exist in /nix/store/35rj46y6s04bpk7gblhj8yd1g9g118dl-systemd-262.2/lib/udev... OK
initrd-udev-rules> Checking that all programs called by absolute paths in udev rules exist... OK
initrd-udev-rules> Verifying udev rules using udevadm verify...
initrd-udev-rules> 
initrd-udev-rules> 53 udev rules files have been checked.
initrd-udev-rules>   Success: 53
initrd-udev-rules>   Fail:    0
initrd-udev-rules> OK
building '/nix/store/lk1z7xsbdwj0jgf0xkckhy3axlsy9xc9-unit-getty-.service.drv'...
building '/nix/store/cz15z88mq3ch136p1s4wya5is9l8ld4r-unit-initrd-find-nixos-closure.service.drv'...
building '/nix/store/x1b3vcww086hpnkm8xcsz0021hg999nv-unit-initrd-nixos-activation.service.drv'...
building '/nix/store/il7ls7k2qln5cyld33lcwb7qzbamw4vj-nuke-refs.drv'...
nuke-refs> Running phase: patchPhase
nuke-refs> Running phase: updateAutotoolsGnuConfigScriptsPhase
nuke-refs> Running phase: configurePhase
nuke-refs> no configure script, doing nothing
nuke-refs> Running phase: buildPhase
nuke-refs> Running phase: checkPhase
nuke-refs> Running phase: installPhase
nuke-refs> no Makefile or custom installPhase, doing nothing
nuke-refs> Running phase: fixupPhase
nuke-refs> shrinking RPATHs of ELF executables and libraries in /nix/store/fr270ia8arrwg0rsn4nib8q2wbp57w4f-nuke-refs
nuke-refs> checking for references to /nix/var/nix/builds/nix-6-4070682671/ in /nix/store/fr270ia8arrwg0rsn4nib8q2wbp57w4f-nuke-refs...
nuke-refs> patching script interpreter paths in /nix/store/fr270ia8arrwg0rsn4nib8q2wbp57w4f-nuke-refs
building '/nix/store/c761xi9b87f5y03jb1zyaiyd7yqn2k7b-initrd-units.drv'...
building '/nix/store/pm487bj9s4wvsl9n10wac6np3rv5j7sp-linux-6.18.67-modules-shrunk.drv'...
linux> kernel version is 6.18.67
linux> root module: ahci
linux>   builtin dependency: ahci
linux> root module: ata_piix
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/ata/ata_piix.ko.xz
linux> root module: autofs
linux>   builtin dependency: autofs4
linux> root module: efivarfs
linux>   builtin dependency: efivarfs
linux> root module: ehci_hcd
linux>   builtin dependency: ehci_hcd
linux> root module: ehci_pci
linux>   builtin dependency: ehci_pci
linux> root module: ext2
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/fs/ext2/ext2.ko.xz
linux> root module: ext4
linux>   builtin dependency: ext4
linux> root module: hid_apple
linux>   builtin dependency: hid_apple
linux> root module: hid_cherry
linux>   builtin dependency: hid_cherry
linux> root module: hid_corsair
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/hid/hid-corsair.ko.xz
linux> root module: hid_generic
linux>   builtin dependency: hid_generic
linux> root module: hid_lenovo
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/hid/hid-lenovo.ko.xz
linux> root module: hid_logitech_dj
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/hid/hid-logitech-dj.ko.xz
linux> root module: hid_logitech_hidpp
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/hid/hid-logitech-hidpp.ko.xz
linux> root module: hid_microsoft
linux>   builtin dependency: hid_microsoft
linux> root module: hid_roccat
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/hid/hid-roccat.ko.xz
linux> root module: mmc_block
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/misc/rpmb-core.ko.xz
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/mmc/core/mmc_block.ko.xz
linux> root module: nvme
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/crypto/hkdf.ko.xz
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/nvme/common/nvme-auth.ko.xz
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/nvme/common/nvme-keyring.ko.xz
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/nvme/host/nvme-core.ko.xz
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/nvme/host/nvme.ko.xz
linux> root module: ohci_hcd
linux>   builtin dependency: ohci_hcd
linux> root module: ohci_pci
linux>   builtin dependency: ohci_pci
linux> root module: pata_marvell
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/ata/pata_marvell.ko.xz
linux> root module: sata_nv
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/ata/sata_nv.ko.xz
linux> root module: sata_sis
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/ata/pata_sis.ko.xz
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/ata/sata_sis.ko.xz
linux> root module: sata_uli
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/ata/sata_uli.ko.xz
linux> root module: sata_via
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/ata/sata_via.ko.xz
linux> root module: sd_mod
linux>   builtin dependency: sd_mod
linux> root module: sr_mod
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/cdrom/cdrom.ko.xz
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/scsi/sr_mod.ko.xz
linux> root module: tpm-crb
linux>   builtin dependency: tpm_crb
linux> root module: tpm-tis
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/char/tpm/tpm_tis_core.ko.xz
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/char/tpm/tpm_tis.ko.xz
linux> root module: uhci_hcd
linux>   builtin dependency: ehci_pci
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/usb/host/uhci-hcd.ko.xz
linux> root module: usbhid
linux>   builtin dependency: usbhid
linux> root module: virtio_blk
linux>   builtin dependency: virtio_blk
linux> root module: virtio_net
linux>   builtin dependency: virtio_net
linux> root module: virtio_pci
linux>   builtin dependency: virtio_pci
linux> root module: virtio_scsi
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/scsi/virtio_scsi.ko.xz
linux> root module: xhci_hcd
linux>   builtin dependency: xhci_hcd
linux> root module: xhci_pci
linux>   builtin dependency: xhci_pci
linux> root module: dm_mod
linux>   copying dependency: /nix/store/n3hsmg3wddzp74wjrkilqygi2sdvqfhy-linux-6.18.67-modules/lib/modules/6.18.67/kernel/drivers/md/dm-mod.ko.xz
linux> lib/firmware/edid not found, skipping.
building '/nix/store/2dxfd0h4ripgm1ky95rgx7qxpbka2pfx-X-Restart-Triggers-systemd-sysctl.drv'...
building '/nix/store/jnb8aq37fkqxd2rw9bp53gphwyvxbxc3-initrd-linux-6.18.67.drv'...
initrd-linux> /bin -> /nix/store/y1mx6hxcyyqsawqxjhgd8qm245d6siw5-initrd-bin-env/bin
initrd-linux> /etc/dbus-1 -> /nix/store/8mblwwarhp7k8znkvkwm6qasba33pdsp-dbus-1
initrd-linux> /etc/group -> /nix/store/ydyj5j23plz1nycnpzk03icfjcjy1grl-initrd-group
initrd-linux> /etc/hostname -> /nix/store/yg3lda0klk2nyrjkjw0di68qn5gppp6n-initrd-hostname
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
building '/nix/store/cs4zc14xymikd1ywsml5lb1dzmsjsq9q-unit-systemd-sysctl.service.drv'...
building '/nix/store/v388hk0h4789kf4hrb71i338zj8cf7gz-boot.json.drv'...
building '/nix/store/v4qy1jalmprd4mq212qnrbhaydl7fvwb-unit-ModemManager.service.drv'...
building '/nix/store/5mam8d0rp7x61p71s8f7d90maa8nb8fa-unit-NetworkManager-dispatcher.service.drv'...
copying path '/nix/store/q2i2439ih24sn99jhq1h96vgnnckvzks-libkrun-1.19.8' from 'https://cache.nixos.org'...
copying path '/nix/store/3isj1zb7jnibphqjvcb4n5y6bg89yrzw-crun-1.31' from 'https://cache.nixos.org'...
copying path '/nix/store/mlrlcv6x0gg8vr9nc0g72h379an5pmig-podman-helper-binary-wrapper' from 'https://cache.nixos.org'...
copying path '/nix/store/w6y6mcc4qvj0jwwdhgbzdg72rcvli5x3-podman-6.2.1' from 'https://cache.nixos.org'...
building '/nix/store/5jvybxhmbqcb40knxa6927k7l9iz7rh0-system-generators.drv'...
building '/nix/store/7plxjm17bbwzry3fsmm72a4cj5v75m4d-tmpfiles.d.drv'...
building '/nix/store/2yzs77ac85gwms76jwfvx1d6mfpdcb9x-system-shutdown.drv'...
building '/nix/store/pjscbpynmwg3x9q4bzx3ql8yw0620nvn-unit-podman-prune.service.drv'...
building '/nix/store/x3j9nzrbdq69dacsb6zmcncqxvxwnw3s-system-path.drv'...
system-path> created 8082 symlinks in user environment
system-path> install-info: warning: no info dir entry in `/nix/store/k3jr4pvpxyk4cw2iadyhsil39ly3ydr9-system-path/share/info/gawknotes.info'
building '/nix/store/l8ybllj7bsl9mh3n0i0n26r77nvc04hb-X-Restart-Triggers-systemd-tmpfiles-resetup.drv'...
building '/nix/store/qqf05ap04gr5am2lhkaix6c0q06rxfcm-X-Restart-Triggers-polkit.drv'...
building '/nix/store/9ilnhbg5fpphx36zs4syjc80f5vrid8y-unit-systemd-tmpfiles-resetup.service.drv'...
building '/nix/store/lh6x4hx1sr0jyalx4cmb5wyrbah6xb3z-unit-polkit.service.drv'...
building '/nix/store/l6mid3l84zvvsr6s76slzr6hgjja79xn-dbus-1.drv'...
building '/nix/store/b64qiq5p34zl8hndwpq2494hmapvbv0q-user-generators.drv'...
building '/nix/store/kwyzf3m67mbhhp6yyx4mkbx7dc7rcgp2-X-Restart-Triggers-dbus-broker.drv'...
building '/nix/store/fpcf2fqphipmymrza94i0qd142pvhr5r-unit-dbus-broker.service.drv'...
building '/nix/store/vxwmkgdpvp7ha2li5g94sbnv2m61kbv7-unit-dbus-broker.service.drv'...
building '/nix/store/2na7vrj74x89mrjjvk90v9krlmaaxgm2-user-units.drv'...
building '/nix/store/kkgbk8kbfggldv8fr6mfr3wfs31s3lc3-system-units.drv'...
building '/nix/store/l1s208vgdk363dcsvm7ig1n7gzmihdg1-etc.drv'...
building '/nix/store/la1lbj27f85i2b2dk9cmblsv28zphidl-activate.drv'...
building '/nix/store/gz7rlhqc6j5arw7g4nxm06zfchqra6n7-nixos-system-sovereign-lab-sovereign-home-m6-lab.drv'...
EVAL_OK
/nix/store/j59c7dczqlj2977k62kx3m1lrg35ra9y-nixos-system-sovereign-lab-sovereign-home-m6-lab
```
