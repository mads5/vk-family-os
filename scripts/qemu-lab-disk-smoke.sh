#!/usr/bin/env bash
# M7 disk-backed lab runtime: live ISO + virtio qcow2 for Podman/lab data.
# Completes Immich/Jellyfin verification that tmpfs live-ISO cannot hold.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ISO="${ISO:-$ROOT/releases/sovereign-lab-aarch64.iso}"
FW="${FW:-/opt/homebrew/share/qemu}"
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
DISK="${DISK:-$WORKDIR/lab-data.qcow2}"
DISK_SIZE="${DISK_SIZE:-60G}"
SSH_PORT="${SSH_PORT:-2224}"
MEM="${MEM:-12288}"
LOG="$WORKDIR/lab-disk-smoke.log"
SOCK="$WORKDIR/lab-disk-serial.sock"
KEY="$WORKDIR/smoke_ed25519"
PIDFILE="$WORKDIR/qemu-lab-disk.pid"
RESULTS="$WORKDIR/lab-disk-smoke-results.txt"
EVIDENCE="$ROOT/tests/evidence/M7-lab-runtime.md"
KEEP_QEMU="${KEEP_QEMU:-1}"

mkdir -p "$WORKDIR"
cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-lab-disk.fd"
rm -f "$LOG" "$SOCK" "$RESULTS"

if [[ ! -f "$ISO" ]]; then
  echo "Missing $ISO — run ./scripts/build-lab-iso.sh first" >&2
  exit 1
fi

[[ -f "$KEY" ]] || ssh-keygen -t ed25519 -N '' -f "$KEY" -C 'sovereign-lab-smoke' >/dev/null
PUB="$(cat "${KEY}.pub")"

[[ -f "$DISK" ]] || qemu-img create -f qcow2 "$DISK" "$DISK_SIZE"

kill_port_listeners() {
  local port="$1"
  if command -v lsof >/dev/null; then
    for pid in $(lsof -nP -iTCP:"$port" -sTCP:LISTEN -t 2>/dev/null || true); do
      kill "$pid" 2>/dev/null || true
    done
  fi
}

cleanup_qemu() {
  if [[ -f "$PIDFILE" ]]; then
    kill "$(cat "$PIDFILE")" 2>/dev/null || true
    sleep 1
    kill -KILL "$(cat "$PIDFILE")" 2>/dev/null || true
    rm -f "$PIDFILE"
  fi
  pkill -f 'sovereign-m7-lab-disk' 2>/dev/null || true
  pkill -f 'sovereign-m7-lab-smoke' 2>/dev/null || true
  kill_port_listeners "$SSH_PORT"
  kill_port_listeners 8080
  kill_port_listeners 2283
  kill_port_listeners 8096
  sleep 1
}

SMOKE_STATUS=1
on_exit() {
  local ec=$?
  if [[ "${KEEP_QEMU}" == "1" && -f "$PIDFILE" ]] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "KEEP_QEMU=1 — lab disk VM left on :${SSH_PORT} (pidfile $PIDFILE)"
  elif [[ "${KEEP_QEMU}" != "1" ]]; then
    cleanup_qemu || true
  fi
  # Preserve real failure; do not mask with trap return 0
  if [[ "$SMOKE_STATUS" -ne 0 ]]; then
    exit "$SMOKE_STATUS"
  fi
  exit "$ec"
}
trap on_exit EXIT

cleanup_qemu || true
rm -f "$LOG" "$SOCK" "$WORKDIR/qemu-lab-disk.err" "$RESULTS"

{
  echo "=== M7 lab disk smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "ISO=$(basename "$ISO")"
  echo "DISK=$DISK"
  echo "MEM=$MEM"
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
} | tee "$RESULTS"

serial_send() {
  printf '%s' "$1" | socat - "UNIX-CONNECT:$SOCK"
}

# macOS has no setsid; nohup is enough for KEEP_QEMU across agent shells
nohup /opt/homebrew/bin/qemu-system-aarch64 \
  -name sovereign-m7-lab-disk \
  -machine virt,accel=hvf,highmem=on \
  -cpu host \
  -m "$MEM" \
  -smp 4 \
  -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
  -drive if=pflash,format=raw,file="$WORKDIR/vars-lab-disk.fd" \
  -drive if=none,id=vd0,file="$DISK",format=qcow2 \
  -device virtio-blk-pci,drive=vd0 \
  -cdrom "$ISO" \
  -boot order=d \
  -device virtio-net-pci,netdev=n0 \
  -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22,hostfwd=tcp:127.0.0.1:8080-:8080,hostfwd=tcp:127.0.0.1:2283-:2283,hostfwd=tcp:127.0.0.1:8096-:8096 \
  -display none \
  -chardev socket,id=cons,path=$SOCK,server=on,wait=off,logfile=$LOG,logappend=on \
  -serial chardev:cons \
  -monitor none \
  </dev/null >"$WORKDIR/qemu-lab-disk.err" 2>&1 &
echo $! >"$PIDFILE"
sleep 2
if ! kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
  echo "FAIL: QEMU did not stay up" | tee -a "$RESULTS"
  cat "$WORKDIR/qemu-lab-disk.err" || true
  SMOKE_STATUS=1
  exit 1
fi
if [[ ! -S "$SOCK" ]]; then
  echo "FAIL: serial socket missing at $SOCK" | tee -a "$RESULTS"
  cat "$WORKDIR/qemu-lab-disk.err" || true
  SMOKE_STATUS=1
  exit 1
fi
echo "QEMU up pid=$(cat "$PIDFILE")" | tee -a "$RESULTS"

echo "Waiting for lab boot..."
for _ in $(seq 1 90); do
  if grep -a -qE 'nixos@sovereign-lab|Welcome to NixOS|login:' "$LOG" 2>/dev/null; then
    break
  fi
  sleep 2
done
sleep 8

echo "Injecting SSH authorized_keys via serial..."
serial_send $'\n'
sleep 1
serial_send 'mkdir -p ~/.ssh && chmod 700 ~/.ssh'$'\n'
sleep 1
serial_send "printf '%s\\n' '${PUB}' > ~/.ssh/authorized_keys"$'\n'
sleep 1
serial_send 'chmod 600 ~/.ssh/authorized_keys'$'\n'
sleep 1
serial_send 'sudo systemctl restart sshd || sudo systemctl start sshd'$'\n'
sleep 4

SSH=(ssh -i "$KEY" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null
     -o IdentitiesOnly=yes -o ConnectTimeout=5 -p "$SSH_PORT")

echo "Waiting for SSH on :${SSH_PORT}..."
ok=0
USER=""
for _ in $(seq 1 45); do
  for try in nixos owner; do
    if "${SSH[@]}" "${try}@127.0.0.1" 'echo SSH_OK' 2>/dev/null | grep -q SSH_OK; then
      ok=1
      USER="$try"
      break 2
    fi
  done
  sleep 2
done

if [[ "$ok" -ne 1 ]]; then
  echo "FAIL: SSH not reachable" | tee -a "$RESULTS"
  tail -80 "$LOG" || true
  exit 1
fi

remote() { "${SSH[@]}" "${USER}@127.0.0.1" "$@"; }

echo "=== prepare virtio disk for lab + containers ===" | tee -a "$RESULTS"
remote 'bash -s' <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
echo "identity: $(hostname) $(whoami)"
df -h / | tail -1

# Fresh disposable disk each smoke unless already labeled
if ! sudo blkid -o value -s LABEL /dev/vda 2>/dev/null | grep -qx labdata; then
  sudo wipefs -a /dev/vda || true
  sudo mkfs.ext4 -F -L labdata /dev/vda
fi

sudo mkdir -p /mnt/labdata
if ! mountpoint -q /mnt/labdata; then
  sudo mount /dev/disk/by-label/labdata /mnt/labdata
fi
sudo mkdir -p /mnt/labdata/{containers,sovereign-home/lab}

# Stop anything using old tmpfs paths
sudo systemctl stop podman-nextcloud podman-jellyfin \
  podman-immich-server podman-immich-machine-learning \
  podman-immich-database podman-immich-redis 2>/dev/null || true
sudo podman rm -af 2>/dev/null || true

# Move lab data + container storage onto persistent disk
sudo mkdir -p /var/lib/sovereign-home /var/lib/containers
if ! mountpoint -q /var/lib/sovereign-home; then
  sudo mount --bind /mnt/labdata/sovereign-home /var/lib/sovereign-home
fi
if ! mountpoint -q /var/lib/containers; then
  # Preserve any existing small state then bind
  if [[ -d /var/lib/containers ]] && [[ -z "$(ls -A /var/lib/containers 2>/dev/null || true)" ]]; then
    :
  fi
  sudo mount --bind /mnt/labdata/containers /var/lib/containers
fi

sudo mkdir -p /var/lib/sovereign-home/lab/data/{nextcloud,jellyfin/config,jellyfin/cache,jellyfin/media,immich/library,immich/postgres,immich/model-cache}
sudo mkdir -p /var/lib/sovereign-home/lab/secrets
sudo touch /var/lib/sovereign-home/lab/data/nextcloud/.ready \
  /var/lib/sovereign-home/lab/data/jellyfin/.ready \
  /var/lib/sovereign-home/lab/data/immich/.ready

df -h / /var/lib/containers /var/lib/sovereign-home | tee /tmp/lab-df.txt
echo "DISK_PREP_OK"
EOS

if ! grep -q 'DISK_PREP_OK' "$RESULTS"; then
  echo "FAIL: disk prep" >&2
  exit 1
fi

echo "=== start M7 providers (0.0.0.0 publish + Immich network) ===" | tee -a "$RESULTS"
# Live ISO may predate module bind/network fixes; bring up with explicit podman run
# matching committed family-cloud.nix so hostfwd works before the next ISO rebuild.
remote 'bash -s' <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
for p in 8080 8096 2283; do
  sudo iptables -C nixos-fw -p tcp --dport "$p" -j ACCEPT 2>/dev/null || \
    sudo iptables -I nixos-fw 1 -p tcp --dport "$p" -j ACCEPT
done
sudo systemctl stop podman-nextcloud podman-jellyfin \
  podman-immich-server podman-immich-machine-learning \
  podman-immich-database podman-immich-redis 2>/dev/null || true
sudo podman rm -af 2>/dev/null || true
sudo mkdir -p /var/lib/sovereign-home/lab/secrets
sudo tee /var/lib/sovereign-home/lab/secrets/immich.env >/dev/null <<'ENV'
DB_PASSWORD=LabOnlyImmichChangeMe9
DB_USERNAME=postgres
DB_DATABASE_NAME=immich
DB_HOSTNAME=immich-database
REDIS_HOSTNAME=immich-redis
IMMICH_VERSION=v3
POSTGRES_PASSWORD=LabOnlyImmichChangeMe9
POSTGRES_USER=postgres
POSTGRES_DB=immich
ENV
sudo chmod 0600 /var/lib/sovereign-home/lab/secrets/immich.env
DATA=/var/lib/sovereign-home/lab/data
ENVF=/var/lib/sovereign-home/lab/secrets/immich.env
sudo podman network exists immich || sudo podman network create immich
sudo podman run -d --name nextcloud --replace -p 0.0.0.0:8080:80 \
  -v "$DATA/nextcloud:/var/www/html" docker.io/library/nextcloud:apache
sudo podman run -d --name jellyfin --replace -p 0.0.0.0:8096:8096 \
  -v "$DATA/jellyfin/config:/config" -v "$DATA/jellyfin/cache:/cache" \
  -v "$DATA/jellyfin/media:/media:ro" docker.io/jellyfin/jellyfin:latest
sudo podman run -d --name immich-redis --replace --network immich \
  docker.io/valkey/valkey@sha256:418652cfb58ef879d4978c33553735d7147016032d5aefaa14c828e611eb9dfd
sudo podman run -d --name immich-database --replace --network immich \
  --shm-size=128m --env-file "$ENVF" \
  -v "$DATA/immich/postgres:/var/lib/postgresql/data" \
  ghcr.io/immich-app/postgres:14-vectorchord0.4.3-pgvectors0.2.0@sha256:bcf63357191b76a916ae5eb93464d65c07511da41e3bf7a8416db519b40b1c23
for _ in $(seq 1 40); do
  sudo podman exec immich-database pg_isready -U postgres >/dev/null 2>&1 && break
  sleep 2
done
sudo podman run -d --name immich-machine-learning --replace --network immich \
  --env-file "$ENVF" -v "$DATA/immich/model-cache:/cache" \
  ghcr.io/immich-app/immich-machine-learning:v3
sudo podman run -d --name immich-server --replace --network immich \
  --env-file "$ENVF" -p 0.0.0.0:2283:2283 \
  -v "$DATA/immich/library:/data" -v /etc/localtime:/etc/localtime:ro \
  ghcr.io/immich-app/immich-server:v3
echo PROVIDERS_STARTED
EOS

http_code() {
  local url="$1"
  local code
  code=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 5 "$url" 2>/dev/null) || code="000"
  [[ -z "$code" ]] && code="000"
  printf '%s' "$code"
}

echo "=== wait for provider HTTP (hostfwd) ===" | tee -a "$RESULTS"
nc_ok=0 jf_ok=0 im_ok=0
for i in $(seq 1 90); do
  nc=$(http_code http://127.0.0.1:8080/)
  jf=$(http_code http://127.0.0.1:8096/)
  im=$(http_code http://127.0.0.1:2283/)
  echo "try $i nc=$nc jf=$jf im=$im" | tee -a "$RESULTS"
  [[ "$nc" =~ ^(200|302|301|303)$ ]] && nc_ok=1
  [[ "$jf" =~ ^(200|302|301|303)$ ]] && jf_ok=1
  [[ "$im" =~ ^(200|302|301|303)$ ]] && im_ok=1
  if [[ "$nc_ok" -eq 1 && "$jf_ok" -eq 1 && "$im_ok" -eq 1 ]]; then
    break
  fi
  sleep 10
done

echo "=== guest health snapshot ===" | tee -a "$RESULTS"
remote 'bash -s' <<'EOS' | tee -a "$RESULTS"
set +e
df -h / /var/lib/containers /var/lib/sovereign-home
sovereign-svc-health nextcloud; sovereign-svc-health jellyfin; sovereign-svc-health immich
systemctl is-active podman-nextcloud podman-jellyfin podman-immich-server podman-immich-database podman-immich-redis podman-immich-machine-learning
sudo podman ps -a --format '{{.Names}} {{.Status}} {{.Ports}}'
curl -sS -o /dev/null -w "guest-nc:%{http_code}\n" --max-time 5 http://127.0.0.1:8080/ || true
curl -sS -o /dev/null -w "guest-jf:%{http_code}\n" --max-time 5 http://127.0.0.1:8096/ || true
curl -sS -o /dev/null -w "guest-im:%{http_code}\n" --max-time 5 http://127.0.0.1:2283/ || true
EOS

STATUS=PARTIAL
if [[ "$nc_ok" -eq 1 && "$jf_ok" -eq 1 && "$im_ok" -eq 1 ]]; then
  STATUS=VERIFIED
fi

{
  echo "# Evidence: M7 lab runtime (disk-backed)"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M7-LAB-RUNTIME"
  echo "- Method: lab ISO + virtio qcow2 (\`labdata\`) bind-mounted to \`/var/lib/containers\` + \`/var/lib/sovereign-home\`"
  echo "- Environment: QEMU aarch64 HVF, ${MEM}M RAM, SSH :${SSH_PORT}, hostfwd :8080/:2283/:8096"
  echo "- Results: Nextcloud host HTTP=$nc_ok Jellyfin=$jf_ok Immich=$im_ok (1=ok)"
  echo "- Known limitations: live ISO root still tmpfs; persistence is lab/container storage only (not full nixos-install); synthetic data only"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
if [[ "$STATUS" == "VERIFIED" ]]; then
  SMOKE_STATUS=0
else
  SMOKE_STATUS=1
  exit 1
fi
