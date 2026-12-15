# Evidence: M7 lab runtime (disk-backed)

- Status: **VERIFIED**
- Source revision: e181bca (+ `family-cloud.nix` 0.0.0.0 binds, firewall ports, Immich network, POSTGRES_* secrets; `scripts/qemu-lab-disk-smoke.sh`)
- Date (UTC): 2026-12-15T17:40:00Z
- Test id: TEST-M7-LAB-RUNTIME
- Method: lab ISO + virtio qcow2 (`labdata`, 60G) bind-mounted to `/var/lib/containers` + `/var/lib/sovereign-home`; providers published on guest `0.0.0.0`; Immich stack on dedicated `immich` podman network
- Environment: QEMU aarch64 HVF, 16384M RAM, SSH `:2224`, hostfwd `:8080`/`:2283`/`:8096`
- Dependencies: M6 VERIFIED; official images (Nextcloud apache, Jellyfin, Immich v3 + compose postgres/valkey digests)
- Result: host HTTP Nextcloud **200**, Jellyfin **302**, Immich **200**
- Known limitations: persistence is lab/container storage only (not full `#vm-lab` nixos-install); live ISO image predated module bind/network fixes — runtime republish matched committed module; rebuild lab ISO to bake fixes; synthetic data only

## Provider results

| Provider | Host HTTP | Notes |
|----------|-----------|-------|
| Nextcloud | 200 | volume on labdata |
| Jellyfin | 302 | starting→healthy |
| Immich | 200 | redis+postgres+ml+server on `immich` network |

## Host commands

```
curl -o /dev/null -w '%{http_code}\n' http://127.0.0.1:8080/   # 200
curl -o /dev/null -w '%{http_code}\n' http://127.0.0.1:8096/   # 302
curl -o /dev/null -w '%{http_code}\n' http://127.0.0.1:2283/   # 200
```
