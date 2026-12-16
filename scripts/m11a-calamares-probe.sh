#!/usr/bin/env bash
# Probe live ISO for Calamares + Sovereign bridge (not a full GUI install).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ARCH="${ARCH:-aarch64}"
ISO="${ISO:-$ROOT/releases/sovereign-home-m1-${ARCH}.iso}"
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
EVIDENCE="$ROOT/tests/evidence/M11A-calamares-probe.md"
RESULTS="$WORKDIR/m11a-calamares-probe-results.txt"
SSH_PORT="${SSH_PORT:-2235}"
FW="${FW:-/opt/homebrew/share/qemu}"
KEY="$WORKDIR/smoke_ed25519"
LOG="$WORKDIR/m11a-calamares-probe.log"
SOCK="$WORKDIR/m11a-calamares-probe.sock"
PIDFILE="$WORKDIR/m11a-calamares-probe.pid"
DISK="$WORKDIR/m11a-calamares-probe.qcow2"

mkdir -p "$WORKDIR"
[[ -f "$ISO" ]] || { echo "Missing $ISO" >&2; exit 1; }
[[ -f "$KEY" ]] || ssh-keygen -t ed25519 -N '' -f "$KEY" -C 'sovereign-cal' >/dev/null
PUB="$(cat "${KEY}.pub")"
ISO_SHA="$(shasum -a 256 "$ISO" | awk '{print $1}')"

cleanup() {
  if [[ -f "$PIDFILE" ]]; then
    kill "$(cat "$PIDFILE")" 2>/dev/null || true
    sleep 1
    kill -KILL "$(cat "$PIDFILE")" 2>/dev/null || true
    rm -f "$PIDFILE"
  fi
}
trap cleanup EXIT

rm -f "$LOG" "$SOCK" "$RESULTS" "$DISK"
qemu-img create -f qcow2 "$DISK" 8G >/dev/null
cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-cal-probe.fd"

{
  echo "=== M11A Calamares probe $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "ISO=$(basename "$ISO") SHA256=$ISO_SHA REV=$(git -C "$ROOT" rev-parse --short HEAD)"
} | tee "$RESULTS"

nohup /opt/homebrew/bin/qemu-system-aarch64 -name sovereign-cal-probe \
  -machine virt,accel=hvf,highmem=on -cpu host -m 4096 -smp 2 \
  -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
  -drive if=pflash,format=raw,file="$WORKDIR/vars-cal-probe.fd" \
  -drive if=none,id=vd0,file="$DISK",format=qcow2 \
  -device virtio-blk-pci,drive=vd0 \
  -device virtio-net-pci,netdev=n0 \
  -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22 \
  -device virtio-gpu-pci -display none \
  -chardev socket,id=cons,path="$SOCK",server=on,wait=off,logfile="$LOG",logappend=on \
  -serial chardev:cons -monitor none \
  -cdrom "$ISO" -boot order=d \
  </dev/null >"$WORKDIR/cal-probe.err" 2>&1 &
echo $! >"$PIDFILE"
sleep 3

for i in $(seq 1 200); do
  if (printf '' | nc -w 1 127.0.0.1 "$SSH_PORT" 2>/dev/null | grep -q OpenSSH); then sleep 5; break; fi
  sleep 3
done

if [[ -S "$SOCK" ]] && command -v socat >/dev/null; then
  printf '%s' $'mkdir -p ~/.ssh && chmod 700 ~/.ssh\n' | socat - "UNIX-CONNECT:$SOCK" || true
  sleep 1
  printf '%s' "printf '%s\\n' '${PUB}' > ~/.ssh/authorized_keys"$'\n' | socat - "UNIX-CONNECT:$SOCK" || true
  sleep 1
  printf '%s' $'chmod 600 ~/.ssh/authorized_keys; sudo systemctl restart sshd\n' | socat - "UNIX-CONNECT:$SOCK" || true
  sleep 5
fi

ssh_opts=(-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o ConnectTimeout=5 -i "$KEY" -p "$SSH_PORT")
LIVE=""
for i in $(seq 1 40); do
  if ssh "${ssh_opts[@]}" nixos@127.0.0.1 true 2>/dev/null; then LIVE=nixos; break; fi
  if ssh "${ssh_opts[@]}" owner@127.0.0.1 true 2>/dev/null; then LIVE=owner; break; fi
  sleep 3
done
[[ -n "$LIVE" ]] || { echo "FAIL: SSH"; exit 1; }

ssh "${ssh_opts[@]}" "${LIVE}@127.0.0.1" "bash -s" <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
command -v calamares >/dev/null && echo CALAMARES_BIN_OK || echo CALAMARES_BIN_MISSING
command -v sovereign-install >/dev/null && echo SOVEREIGN_INSTALL_OK || echo SOVEREIGN_INSTALL_MISSING
test -f /etc/sovereign-home/INSTALL-FLAKE.txt && echo INSTALL_FLAKE_TXT_OK || true
test -f /etc/sovereign-home/CALAMARES.txt && echo CALAMARES_TXT_OK || echo CALAMARES_TXT_MISSING
command -v sovereign-calamares-bridge >/dev/null && echo BRIDGE_OK || echo BRIDGE_MISSING
ls /run/current-system/sw/share/applications/*calamares* 2>/dev/null | head -3 || true
ls /run/current-system/sw/share/applications/*sovereign-install* 2>/dev/null | head -3 || true
echo PROBE_DONE
EOS

# Full GUI Calamares → disk persist remains NOT TESTED (needs interactive Plasma).
STATUS=PARTIAL
if grep -q CALAMARES_BIN_OK "$RESULTS" && grep -q SOVEREIGN_INSTALL_OK "$RESULTS"; then
  STATUS=PARTIAL
fi
{
  echo "# Evidence: M11A Calamares presence probe"
  echo
  echo "- Status: **${STATUS}** (presence only — GUI install NOT TESTED)"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- ISO SHA256: $ISO_SHA"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M11A-CALAMARES-PROBE"
  echo "- Method: live ISO boot; check calamares + sovereign-install + bridge files"
  echo "- Known limitations: does not drive Calamares UI or prove flake persistence via GUI"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"
echo "STATUS=$STATUS Evidence=$EVIDENCE"
