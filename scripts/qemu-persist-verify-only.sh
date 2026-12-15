#!/usr/bin/env bash
# Re-verify installed-disk persistence against an existing qcow2 (skip nixos-install).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
export DISK="${DISK:-$WORKDIR/persist-disk.qcow2}"
export SSH_PORT="${SSH_PORT:-2223}"
export MEM="${MEM:-4096}"
export ISO="${ISO:-$ROOT/releases/sovereign-home-m1-aarch64.iso}" # unused for disk boot
MARKER_CONTENT="sovereign-home-m1-persist-reverify-$(date -u +%Y%m%dT%H%M%SZ)"

# shellcheck disable=SC1091
# Reuse helpers by sourcing a trimmed runner — inline minimal copy instead.
FW="${FW:-/opt/homebrew/share/qemu}"
LOG="$WORKDIR/persist-reverify.log"
SOCK="$WORKDIR/persist-serial.sock"
KEY="$WORKDIR/smoke_ed25519"
RESULTS="$WORKDIR/persist-reverify-results.txt"
EVIDENCE="$ROOT/tests/evidence/M1-2026-12-15-persist-smoke.md"
STAGE="$WORKDIR/flake-stage"
PUB="$(cat "${KEY}.pub")"

mkdir -p "$WORKDIR"
rm -f "$LOG" "$SOCK" "$WORKDIR/qemu-persist.pid" "$RESULTS"
cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-persist.fd"

cleanup() {
  if [[ -f "$WORKDIR/qemu-persist.pid" ]]; then
    kill "$(cat "$WORKDIR/qemu-persist.pid")" 2>/dev/null || true
    sleep 1
    kill -KILL "$(cat "$WORKDIR/qemu-persist.pid")" 2>/dev/null || true
    rm -f "$WORKDIR/qemu-persist.pid"
  fi
}
trap cleanup EXIT

ssh_as() {
  local user="$1"
  shift
  ssh -i "$KEY" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
    -o IdentitiesOnly=yes -o ConnectTimeout=5 -p "$SSH_PORT" \
    "${user}@127.0.0.1" "$@"
}

start_disk() {
  cleanup || true
  rm -f "$SOCK"
  /opt/homebrew/bin/qemu-system-aarch64 \
    -name sovereign-m1-persist-reverify \
    -machine virt,accel=hvf,highmem=on \
    -cpu host \
    -m "$MEM" \
    -smp 4 \
    -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
    -drive if=pflash,format=raw,file="$WORKDIR/vars-persist.fd" \
    -drive if=none,id=vd0,file="$DISK",format=qcow2 \
    -device virtio-blk-pci,drive=vd0 \
    -device virtio-net-pci,netdev=n0 \
    -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22 \
    -virtfs local,path="$STAGE",mount_tag=hostrepo,security_model=none,id=hostrepo,readonly=on \
    -device virtio-gpu-pci \
    -display none \
    -boot order=c \
    -chardev socket,id=cons,path="$SOCK",server=on,wait=off,logfile="$LOG",logappend=on \
    -serial chardev:cons \
    -monitor none \
    >/dev/null 2>&1 &
  echo $! >"$WORKDIR/qemu-persist.pid"
}

wait_ssh() {
  local user="$1"
  for _ in $(seq 1 60); do
    if ssh_as "$user" 'echo SSH_OK' 2>/dev/null | grep -q SSH_OK; then
      return 0
    fi
    sleep 2
  done
  echo "FAIL: SSH as $user" | tee -a "$RESULTS"
  return 1
}

guest_shutdown() {
  local user="$1"
  ssh_as "$user" 'sudo poweroff' 2>/dev/null || true
  for _ in $(seq 1 30); do
    if ! kill -0 "$(cat "$WORKDIR/qemu-persist.pid" 2>/dev/null)" 2>/dev/null; then
      rm -f "$WORKDIR/qemu-persist.pid"
      return 0
    fi
    sleep 2
  done
  cleanup || true
}

{
  echo "=== reverify $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "DISK=$DISK"
  echo "MARKER=$MARKER_CONTENT"
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
} | tee "$RESULTS"

start_disk
echo "Waiting for installed guest..."
sleep 25
wait_ssh owner

ssh_as owner env "MARKER_CONTENT=$MARKER_CONTENT" bash -s <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
hostname
grep PRETTY_NAME /etc/os-release
printf '%s\n' "$MARKER_CONTENT" > ~/sovereign-persist-marker.txt
sync
cat ~/sovereign-persist-marker.txt
echo "MARKER_WRITTEN"
EOS

guest_shutdown owner
sleep 3
start_disk
sleep 25
wait_ssh owner

ssh_as owner env "MARKER_CONTENT=$MARKER_CONTENT" bash -s <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
echo "=== verify marker ==="
hostname
cat ~/sovereign-persist-marker.txt
test "$(cat ~/sovereign-persist-marker.txt)" = "$MARKER_CONTENT"
echo "PERSIST_OK"
EOS

STATUS=FAILED
grep -q 'PERSIST_OK' "$RESULTS" && STATUS=VERIFIED

{
  echo "# Evidence: M1 installed-disk persistence smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD) (+ openssh on vm-dev; uncommitted until checkpoint)"
  echo "- ISO SHA256: $(awk '{print $1}' "$ROOT/releases/sovereign-home-m1-aarch64.iso.sha256")"
  echo "- Method: CLI \`nixos-install --flake #vm-dev\` into qcow2; marker write → reboot → read"
  echo "- Environment: QEMU aarch64 HVF, virtio disk, SSH hostfwd :${SSH_PORT}"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M1-PERSIST-SMOKE"
  echo "- Known limitations: not Calamares GUI; not physical disk; builder OrbStack was Stopped during this session"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
[[ "$STATUS" == "VERIFIED" ]]
