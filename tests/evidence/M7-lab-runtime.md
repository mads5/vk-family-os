# Evidence: M7 lab runtime (live ISO)

- Status: **PARTIAL** (Nextcloud VERIFIED live; Jellyfin/Immich blocked by live-ISO disk)
- Source revision: ec0a68b (+ lab ISO / bind fixes uncommitted at capture)
- Date (UTC): 2026-12-15
- Test id: TEST-M7-LAB-RUNTIME
- Guest: `sovereign-lab-live` via QEMU HVF, SSH `:2224`, hostfwd `:8080`

## Results

| Provider | Result | Notes |
|----------|--------|-------|
| Nextcloud | VERIFIED | Image pull + container up; admin setup completed (SQLite); host `http://127.0.0.1:8080` → HTTP 302 |
| Jellyfin | PARTIAL | Image pulled; container started then exited (133) under ~4G tmpfs pressure |
| Immich | BLOCKED | `ghcr.io/immich-app/postgres` pull failed: **no space left on device** (`/` is 3.9G tmpfs @ ~99%) |

## Limitations

- Live minimal ISO root is tmpfs sized from guest RAM; three heavy images do not fit with Nextcloud retained.
- Disk-backed lab install (qcow2) or larger RAM+dedicated container volume required before claiming Immich/Jellyfin VERIFIED.
- Port binds updated to guest `0.0.0.0` so QEMU hostfwd works (documented in SERVICES.md).
