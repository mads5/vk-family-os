#!/usr/bin/env bash
# Boot lab ISO; SSH in; enable M7 providers (pull images). KEEP_QEMU=1 by default.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ISO="${ISO:-$ROOT/releases/sovereign-lab-aarch64.iso}"
FW="${FW:-/opt/homebrew/share/qemu}"
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
SSH_PORT="${SSH_PORT:-2224}"
LOG="$WORKDIR/lab-smoke.log"
SOCK="$WORKDIR/lab-serial.sock"
KEY="$WORKDIR/smoke_ed25519"
PIDFILE="$WORKDIR/qemu-lab.pid"
KEEP_QEMU="${KEEP_QEMU:-1}"

if [[ ! -f "$ISO" ]]; then
  echo "Missing $ISO — run ./scripts/build-lab-iso.sh first" >&2
  exit 1
fi

mkdir -p "$WORKDIR"
cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-lab.fd"

if [[ -f "$PIDFILE" ]]; then
  kill "$(cat "$PIDFILE")" 2>/dev/null || true
  sleep 1
  kill -KILL "$(cat "$PIDFILE")" 2>/dev/null || true
fi
pkill -f 'sovereign-m7-lab-smoke' 2>/dev/null || true
if command -v lsof >/dev/null; then
  for pid in $(lsof -nP -iTCP:"$SSH_PORT" -sTCP:LISTEN -t 2>/dev/null || true); do
    kill "$pid" 2>/dev/null || true
  done
  sleep 1
fi
rm -f "$LOG" "$SOCK" "$PIDFILE"

[[ -f "$KEY" ]] || ssh-keygen -t ed25519 -N '' -f "$KEY" -C 'sovereign-lab-smoke' >/dev/null
PUB="$(cat "${KEY}.pub")"

cleanup() {
  if [[ "${KEEP_QEMU}" == "1" ]]; then
    echo "KEEP_QEMU=1 — lab VM left running on :${SSH_PORT} (pidfile $PIDFILE)"
    return 0
  fi
  if [[ -f "$PIDFILE" ]]; then
    kill "$(cat "$PIDFILE")" 2>/dev/null || true
    sleep 1
    kill -KILL "$(cat "$PIDFILE")" 2>/dev/null || true
    rm -f "$PIDFILE"
  fi
}
trap cleanup EXIT

serial_send() {
  printf '%s' "$1" | socat - "UNIX-CONNECT:$SOCK"
}

# nohup so QEMU survives when this script (and agent shells) exit (macOS has no setsid)
nohup /opt/homebrew/bin/qemu-system-aarch64 \
  -name sovereign-m7-lab-smoke \
  -machine virt,accel=hvf,highmem=on \
  -cpu host \
  -m 12288 \
  -smp 4 \
  -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
  -drive if=pflash,format=raw,file="$WORKDIR/vars-lab.fd" \
  -cdrom "$ISO" \
  -boot order=d \
  -device virtio-net-pci,netdev=n0 \
  -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22,hostfwd=tcp:127.0.0.1:8080-:8080,hostfwd=tcp:127.0.0.1:2283-:2283,hostfwd=tcp:127.0.0.1:8096-:8096 \
  -display none \
  -chardev socket,id=cons,path=$SOCK,server=on,wait=off,logfile=$LOG,logappend=on \
  -serial chardev:cons \
  -monitor none \
  </dev/null >/dev/null 2>&1 &
echo $! >"$PIDFILE"


echo "Waiting for lab boot (~2 min)..."
for i in $(seq 1 90); do
  if grep -a -qE 'nixos@sovereign-lab|Welcome to NixOS|login:' "$LOG" 2>/dev/null; then
    break
  fi
  sleep 2
done
sleep 8

echo "Injecting SSH authorized_keys via serial..."
serial_send $'\n'
sleep 1
# Live minimal ISO uses nixos; owner also exists — try nixos first for inject
serial_send 'mkdir -p ~/.ssh && chmod 700 ~/.ssh'$'\n'
sleep 1
serial_send "echo '${PUB}' >> ~/.ssh/authorized_keys"$'\n'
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
for i in $(seq 1 45); do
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
  echo "FAIL: SSH not reachable" >&2
  tail -80 "$LOG" || true
  exit 1
fi

remote() { "${SSH[@]}" "${USER}@127.0.0.1" "$@"; }

echo "=== identity ==="
remote 'hostname; whoami; command -v sovereign-svc-health; command -v podman'

echo "=== enable M7 providers (image pull may take several minutes) ==="
remote 'sudo mkdir -p /var/lib/sovereign-home/lab/data/{nextcloud,jellyfin,immich} && sudo touch /var/lib/sovereign-home/lab/data/nextcloud/.ready /var/lib/sovereign-home/lab/data/jellyfin/.ready /var/lib/sovereign-home/lab/data/immich/.ready'
remote 'sudo systemctl start sovereign-lab-secrets.service || true'
remote 'sudo systemctl start podman-nextcloud.service' || true
remote 'sudo systemctl start podman-jellyfin.service' || true
remote 'sudo systemctl start podman-immich-redis.service podman-immich-database.service' || true
remote 'sudo systemctl start podman-immich-machine-learning.service podman-immich-server.service' || true

echo "=== health ==="
remote 'sovereign-svc-health nextcloud || true'
remote 'sovereign-svc-health jellyfin || true'
remote 'sovereign-svc-health immich || true'
remote 'systemctl is-active podman-nextcloud podman-jellyfin podman-immich-server || true'

echo
echo "Lab VM up. SSH: ssh -i $KEY -p $SSH_PORT ${USER}@127.0.0.1"
echo "URLs (hostfwd): http://127.0.0.1:8080  http://127.0.0.1:2283  http://127.0.0.1:8096"
