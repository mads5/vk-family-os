#!/usr/bin/env bash
# M5 Kernel Lab live smoke: boot klab ISO → SSH → stock kernel + build tools.
# Asserts production configs have no kernelPackages override. No full kernel compile.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ISO="${ISO:-$ROOT/releases/sovereign-klab-aarch64.iso}"
FW="${FW:-/opt/homebrew/share/qemu}"
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
SSH_PORT="${SSH_PORT:-2227}"
MEM="${MEM:-4096}"
LOG="$WORKDIR/klab-smoke.log"
SOCK="$WORKDIR/klab-serial.sock"
KEY="$WORKDIR/smoke_ed25519"
PIDFILE="$WORKDIR/qemu-klab.pid"
RESULTS="$WORKDIR/klab-smoke-results.txt"
EVIDENCE="$ROOT/tests/evidence/M5-lab-runtime.md"
KEEP_QEMU="${KEEP_QEMU:-0}"

mkdir -p "$WORKDIR"
cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-klab.fd"
rm -f "$LOG" "$SOCK" "$RESULTS" "$WORKDIR/qemu-klab.err"

if [[ ! -f "$ISO" ]]; then
  echo "Missing $ISO — run ./scripts/build-klab-iso.sh first" >&2
  exit 1
fi

[[ -f "$KEY" ]] || ssh-keygen -t ed25519 -N '' -f "$KEY" -C 'sovereign-klab-smoke' >/dev/null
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
  pkill -f 'sovereign-m5-klab' 2>/dev/null || true
  kill_port "$SSH_PORT"
  sleep 1
}

SMOKE_STATUS=1
on_exit() {
  local ec=$?
  if [[ "${KEEP_QEMU}" == "1" && -f "$PIDFILE" ]] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "KEEP_QEMU=1 — klab VM left on :${SSH_PORT} (pidfile $PIDFILE)"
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
  echo "=== M5 klab runtime smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "ISO=$(basename "$ISO")"
  echo "MEM=$MEM"
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
} | tee "$RESULTS"

serial_send() {
  printf '%s' "$1" | socat - "UNIX-CONNECT:$SOCK"
}

nohup /opt/homebrew/bin/qemu-system-aarch64 \
  -name sovereign-m5-klab \
  -machine virt,accel=hvf,highmem=on \
  -cpu host \
  -m "$MEM" \
  -smp 4 \
  -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
  -drive if=pflash,format=raw,file="$WORKDIR/vars-klab.fd" \
  -cdrom "$ISO" \
  -boot order=d \
  -device virtio-net-pci,netdev=n0 \
  -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22 \
  -display none \
  -chardev socket,id=cons,path=$SOCK,server=on,wait=off,logfile=$LOG,logappend=on \
  -serial chardev:cons \
  -monitor none \
  </dev/null >"$WORKDIR/qemu-klab.err" 2>&1 &
echo $! >"$PIDFILE"
sleep 2
if ! kill -0 "$(cat "$PIDFILE")" 2>/dev/null || [[ ! -S "$SOCK" ]]; then
  echo "FAIL: QEMU did not start" | tee -a "$RESULTS"
  cat "$WORKDIR/qemu-klab.err" || true
  SMOKE_STATUS=1
  exit 1
fi
echo "QEMU up pid=$(cat "$PIDFILE")" | tee -a "$RESULTS"

echo "Waiting for klab boot..."
for _ in $(seq 1 90); do
  if grep -a -qE 'nixos@sovereign-klab|Welcome to NixOS|login:' "$LOG" 2>/dev/null; then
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

echo "=== kernel lab checks ===" | tee -a "$RESULTS"
remote 'bash -s' <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
echo "hostname=$(hostname)"
grep PRETTY_NAME /etc/os-release || true
test -f /etc/sovereign-home/klab-README.txt
# Stock running kernel (distribution)
uname -s
uname -r
uname -m
# Build tools present (no full compile in automated smoke)
command -v gcc
command -v make
command -v bc
command -v bison
command -v flex
command -v pkg-config
command -v perl
gcc --version | head -1
make --version | head -1
# Toolchain smoke: compile tiny C program (not a kernel build)
cat > /tmp/klab-hello.c <<'C'
#include <stdio.h>
int main(void) { puts("KLAB_TOOLCHAIN_OK"); return 0; }
C
gcc -O2 -o /tmp/klab-hello /tmp/klab-hello.c
/tmp/klab-hello | grep -q KLAB_TOOLCHAIN_OK
# Negatives: not desktop / not home-cloud
! command -v plasmashell >/dev/null 2>&1
! systemctl is-enabled display-manager.service >/dev/null 2>&1
! test -d /var/lib/sovereign-home/lab/data/nextcloud
echo KLAB_RUNTIME_OK
EOS

if ! grep -q 'KLAB_RUNTIME_OK' "$RESULTS"; then
  echo "FAIL: klab runtime checks" >&2
  SMOKE_STATUS=1
  exit 1
fi

echo "=== host: production patch count / no lab leakage ===" | tee -a "$RESULTS"
# Product configs must not assign custom kernel packages/patches (ignore comments)
hits=$(grep -R --include='*.nix' -nE '^[[:space:]]*boot\.kernelPackages[[:space:]]*=' \
  "$ROOT/machines/vm-dev" "$ROOT/machines/vm-family" "$ROOT/machines/vm-lab" \
  "$ROOT/machines/vm-dev-iso" "$ROOT/machines/vm-lab-iso" "$ROOT/modules/base.nix" \
  "$ROOT/modules/profiles/personal.nix" "$ROOT/modules/profiles/family.nix" \
  2>/dev/null || true)
if [[ -n "$hits" ]]; then
  echo "FAIL: production kernelPackages override found:" | tee -a "$RESULTS"
  echo "$hits" | tee -a "$RESULTS"
  SMOKE_STATUS=1
  exit 1
fi
echo "NO_PROD_KERNEL_OVERRIDE" | tee -a "$RESULTS"
! grep -qE '^[[:space:]]*boot\.kernelPackages[[:space:]]*=' "$ROOT/modules/profiles/kernel-lab.nix"
! grep -qE '^[[:space:]]*boot\.kernelPatches[[:space:]]*=' "$ROOT/modules/profiles/kernel-lab.nix"
! grep -q 'profiles/kernel-lab' "$ROOT/modules/profiles/personal.nix"
! grep -q 'vm-klab' "$ROOT/machines/vm-dev/default.nix"
echo "HOST_NEGATIVE_OK" | tee -a "$RESULTS"
echo "PRODUCTION_KERNEL_PATCHES=0" | tee -a "$RESULTS"

STATUS=VERIFIED
SMOKE_STATUS=0

{
  echo "# Evidence: M5 Kernel Lab runtime"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- ISO SHA256: $(awk '{print $1}' "$ROOT/releases/sovereign-klab-aarch64.iso.sha256" 2>/dev/null || echo pending)"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M5-LAB-RUNTIME"
  echo "- Method: QEMU HVF boot \`sovereign-klab\` live ISO → SSH → stock \`uname\` + toolchain compile + production-patch negatives"
  echo "- Environment: QEMU aarch64, ${MEM}M RAM, SSH :${SSH_PORT}"
  echo "- Production kernel patches: **0**"
  echo "- Known limitations: no full upstream kernel compile in this smoke; \`../linux\` not mounted"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
