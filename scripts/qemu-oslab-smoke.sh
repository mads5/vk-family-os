#!/usr/bin/env bash
# M4 Open Source Lab live smoke: boot oslab ISO → SSH → verify isolate workflow tools.
# Negative: no Plasma desktop units/binaries. KEEP_QEMU=0 by default.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ISO="${ISO:-$ROOT/releases/sovereign-oslab-aarch64.iso}"
FW="${FW:-/opt/homebrew/share/qemu}"
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
SSH_PORT="${SSH_PORT:-2226}"
MEM="${MEM:-4096}"
LOG="$WORKDIR/oslab-smoke.log"
SOCK="$WORKDIR/oslab-serial.sock"
KEY="$WORKDIR/smoke_ed25519"
PIDFILE="$WORKDIR/qemu-oslab.pid"
RESULTS="$WORKDIR/oslab-smoke-results.txt"
EVIDENCE="$ROOT/tests/evidence/M4-lab-runtime.md"
KEEP_QEMU="${KEEP_QEMU:-0}"

mkdir -p "$WORKDIR"
cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-oslab.fd"
rm -f "$LOG" "$SOCK" "$RESULTS" "$WORKDIR/qemu-oslab.err"

if [[ ! -f "$ISO" ]]; then
  echo "Missing $ISO — run ./scripts/build-oslab-iso.sh first" >&2
  exit 1
fi

[[ -f "$KEY" ]] || ssh-keygen -t ed25519 -N '' -f "$KEY" -C 'sovereign-oslab-smoke' >/dev/null
PUB="$(cat "${KEY}.pub")"

kill_port() {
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
  pkill -f 'sovereign-m4-oslab' 2>/dev/null || true
  kill_port "$SSH_PORT"
  sleep 1
}

SMOKE_STATUS=1
on_exit() {
  local ec=$?
  if [[ "${KEEP_QEMU}" == "1" && -f "$PIDFILE" ]] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "KEEP_QEMU=1 — oslab VM left on :${SSH_PORT} (pidfile $PIDFILE)"
  else
    cleanup_qemu || true
  fi
  if [[ "$SMOKE_STATUS" -ne 0 ]]; then
    exit "$SMOKE_STATUS"
  fi
  exit "$ec"
}
trap on_exit EXIT

cleanup_qemu || true

{
  echo "=== M4 oslab runtime smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "ISO=$(basename "$ISO")"
  echo "MEM=$MEM"
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
} | tee "$RESULTS"

serial_send() {
  printf '%s' "$1" | socat - "UNIX-CONNECT:$SOCK"
}

nohup /opt/homebrew/bin/qemu-system-aarch64 \
  -name sovereign-m4-oslab \
  -machine virt,accel=hvf,highmem=on \
  -cpu host \
  -m "$MEM" \
  -smp 4 \
  -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
  -drive if=pflash,format=raw,file="$WORKDIR/vars-oslab.fd" \
  -cdrom "$ISO" \
  -boot order=d \
  -device virtio-net-pci,netdev=n0 \
  -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22 \
  -display none \
  -chardev socket,id=cons,path=$SOCK,server=on,wait=off,logfile=$LOG,logappend=on \
  -serial chardev:cons \
  -monitor none \
  </dev/null >"$WORKDIR/qemu-oslab.err" 2>&1 &
echo $! >"$PIDFILE"
sleep 2
if ! kill -0 "$(cat "$PIDFILE")" 2>/dev/null || [[ ! -S "$SOCK" ]]; then
  echo "FAIL: QEMU did not start" | tee -a "$RESULTS"
  cat "$WORKDIR/qemu-oslab.err" || true
  SMOKE_STATUS=1
  exit 1
fi
echo "QEMU up pid=$(cat "$PIDFILE")" | tee -a "$RESULTS"

echo "Waiting for oslab boot..."
for _ in $(seq 1 90); do
  if grep -a -qE 'nixos@sovereign-oslab|Welcome to NixOS|login:' "$LOG" 2>/dev/null; then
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
  SMOKE_STATUS=1
  exit 1
fi

remote() { "${SSH[@]}" "${USER}@127.0.0.1" "$@"; }

echo "=== isolate workflow checks ===" | tee -a "$RESULTS"
remote 'bash -s' <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
echo "hostname=$(hostname)"
grep PRETTY_NAME /etc/os-release || true
test -f /etc/sovereign-home/oslab-README.txt
# Lab tools (discover/try)
command -v git
command -v curl
command -v jq
command -v rg
command -v fd
command -v tree
command -v python3
git --version
# Discover: synthetic candidate note (not family data)
mkdir -p ~/oslab-candidates
printf '%s\n' \
  'candidate: hello (synthetic)' \
  'license: GPL-3.0-or-later' \
  'upstream: https://www.gnu.org/software/hello/' \
  'decision: try-only; do-not-promote' \
  >~/oslab-candidates/hello.txt
test -s ~/oslab-candidates/hello.txt
# Try: run a stock tool only (no untrusted download)
python3 -c 'print("TRY_OK")'
# Negative: no Plasma desktop
! command -v plasmashell >/dev/null 2>&1
! systemctl is-enabled display-manager.service >/dev/null 2>&1
! systemctl is-active display-manager.service >/dev/null 2>&1
# Negative: not home-cloud
! test -d /var/lib/sovereign-home/lab/data/nextcloud
echo OSLAB_RUNTIME_OK
EOS

if ! grep -q 'OSLAB_RUNTIME_OK' "$RESULTS"; then
  echo "FAIL: oslab runtime checks" >&2
  SMOKE_STATUS=1
  exit 1
fi

# Host-side negative: personal profile still does not import oslab
! grep -q 'profiles/lab.nix' "$ROOT/modules/profiles/personal.nix"
! grep -q 'vm-oslab' "$ROOT/machines/vm-dev/default.nix"
echo "HOST_NEGATIVE_OK" | tee -a "$RESULTS"

STATUS=VERIFIED
SMOKE_STATUS=0

{
  echo "# Evidence: M4 Open Source Lab runtime"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- ISO SHA256: $(awk '{print $1}' "$ROOT/releases/sovereign-oslab-aarch64.iso.sha256" 2>/dev/null || echo pending)"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M4-LAB-RUNTIME"
  echo "- Method: QEMU HVF boot \`sovereign-oslab\` live ISO → SSH → tools + synthetic candidate note + desktop negatives"
  echo "- Environment: QEMU aarch64, ${MEM}M RAM, SSH :${SSH_PORT}"
  echo "- Known limitations: live ISO only (not promote-to-profile automation); no untrusted upstream install"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
