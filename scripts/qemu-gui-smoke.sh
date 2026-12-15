#!/usr/bin/env bash
# Boot live ISO; inject ephemeral SSH key via serial socket; probe display stack + apps.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ISO="${ISO:-$ROOT/releases/sovereign-home-m1-aarch64.iso}"
FW="${FW:-/opt/homebrew/share/qemu}"
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
SSH_PORT="${SSH_PORT:-2222}"
LOG="$WORKDIR/gui-smoke.log"
SOCK="$WORKDIR/serial.sock"
KEY="$WORKDIR/smoke_ed25519"
RESULTS="$WORKDIR/gui-smoke-results.txt"
EVIDENCE="$ROOT/tests/evidence/M1-2026-12-15-gui-smoke.md"

mkdir -p "$WORKDIR"
cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-gui.fd"
# Stale QEMU from a prior smoke can keep :2222 and poison SSH probes.
if [[ -f "$WORKDIR/qemu-gui.pid" ]]; then
  kill "$(cat "$WORKDIR/qemu-gui.pid")" 2>/dev/null || true
  sleep 1
  kill -KILL "$(cat "$WORKDIR/qemu-gui.pid")" 2>/dev/null || true
fi
pkill -f 'sovereign-m1-gui-smoke' 2>/dev/null || true
if command -v lsof >/dev/null; then
  for pid in $(lsof -nP -iTCP:"$SSH_PORT" -sTCP:LISTEN -t 2>/dev/null || true); do
    kill "$pid" 2>/dev/null || true
  done
  sleep 1
fi
rm -f "$LOG" "$SOCK" "$WORKDIR/qemu-gui.pid" "$RESULTS"

if [[ ! -f "$KEY" ]]; then
  ssh-keygen -t ed25519 -N '' -f "$KEY" -C 'sovereign-m1-smoke' >/dev/null
fi
PUB="$(cat "${KEY}.pub")"

cleanup() {
  # Set KEEP_QEMU=1 so a follow-on smoke (e.g. m3-capability-smoke.sh ssh) can reuse the guest.
  if [[ "${KEEP_QEMU:-0}" == "1" ]]; then
    return 0
  fi
  if [[ -f "$WORKDIR/qemu-gui.pid" ]]; then
    kill "$(cat "$WORKDIR/qemu-gui.pid")" 2>/dev/null || true
    sleep 1
    kill -KILL "$(cat "$WORKDIR/qemu-gui.pid")" 2>/dev/null || true
    rm -f "$WORKDIR/qemu-gui.pid"
  fi
}
trap cleanup EXIT

serial_send() {
  # shellcheck disable=SC2059
  printf '%s' "$1" | socat - "UNIX-CONNECT:$SOCK"
}

/opt/homebrew/bin/qemu-system-aarch64 \
  -name sovereign-m1-gui-smoke \
  -machine virt,accel=hvf,highmem=on \
  -cpu host \
  -m 6144 \
  -smp 4 \
  -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
  -drive if=pflash,format=raw,file="$WORKDIR/vars-gui.fd" \
  -cdrom "$ISO" \
  -boot order=d \
  -device virtio-gpu-pci \
  -device virtio-net-pci,netdev=n0 \
  -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22 \
  -display none \
  -chardev socket,id=cons,path=$SOCK,server=on,wait=off,logfile=$LOG,logappend=on \
  -serial chardev:cons \
  -monitor none \
  >/dev/null 2>&1 &
echo $! >"$WORKDIR/qemu-gui.pid"

echo "Waiting for boot (~2 min)..."
for i in $(seq 1 90); do
  if grep -a -q 'nixos@sovereign-live|Welcome to NixOS sovereign-home' "$LOG" 2>/dev/null; then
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
serial_send "echo '${PUB}' >> ~/.ssh/authorized_keys"$'\n'
sleep 1
serial_send 'chmod 600 ~/.ssh/authorized_keys'$'\n'
sleep 1
serial_send 'sudo systemctl restart sshd || sudo systemctl start sshd'$'\n'
sleep 4

SSH=(ssh -i "$KEY" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null
     -o IdentitiesOnly=yes -o ConnectTimeout=5 -p "$SSH_PORT" nixos@127.0.0.1)

echo "Waiting for SSH on :${SSH_PORT}..."
ok=0
for i in $(seq 1 45); do
  if "${SSH[@]}" 'echo SSH_OK' 2>/dev/null | grep -q SSH_OK; then
    ok=1
    break
  fi
  sleep 2
done

if [[ "$ok" -ne 1 ]]; then
  echo "FAIL: SSH not reachable after serial inject" | tee "$RESULTS"
  tail -100 "$LOG" || true
  exit 1
fi

remote() { "${SSH[@]}" "$@"; }

{
  echo "=== uname / os-release ==="
  remote 'uname -a; grep PRETTY_NAME /etc/os-release'
  echo "=== network ==="
  remote 'curl -fsS -o /dev/null -w "%{http_code}\n" --max-time 15 https://example.com || echo CURL_FAIL'
  echo "=== start display-manager ==="
  remote 'sudo systemctl start display-manager; sleep 15; systemctl is-active display-manager || true'
  echo "=== processes ==="
  remote 'ps aux | grep -E "[s]ddm|[p]lasmashell|[p]lasma-plasmashell|[k]win_wayland|[k]win_x11|[X]org|[X]wayland" || echo NO_DESKTOP_PROCS'
  echo "=== binaries ==="
  remote 'command -v firefox; command -v dolphin; command -v konsole; firefox --version; dolphin --version 2>&1 | head -2; konsole --version 2>&1 | head -2'
  echo "=== DISPLAY apps ==="
  remote 'export DISPLAY=:0; timeout 25 firefox --screenshot /tmp/ff.png https://example.org 2>&1 | tail -25; ls -la /tmp/ff.png 2>&1 || echo NO_SCREENSHOT'
  # Prefer Wayland socket (Plasma 6); X11 DISPLAY-only probes often abort headless
  remote 'export WAYLAND_DISPLAY=wayland-1; timeout 10 dolphin --version >/dev/null 2>&1 && echo DOLPHIN_OK || echo DOLPHIN_FAIL'
  remote 'export WAYLAND_DISPLAY=wayland-1; timeout 10 konsole --version >/dev/null 2>&1 && echo KONSOLE_OK || echo KONSOLE_FAIL'
  echo "=== journal display-manager ==="
  remote 'journalctl -u display-manager -b --no-pager 2>/dev/null | tail -50 || true'
} | tee "$RESULTS"

STATUS=FAILED
grep -q 'active' "$RESULTS" && grep -q 'Mozilla Firefox|firefox' "$RESULTS" && STATUS=PARTIAL
grep -q 'plasmashell|sddm' "$RESULTS" && grep -q 'DOLPHIN_OK|firefox-' "$RESULTS" && STATUS=PARTIAL
grep -q '^active$' "$RESULTS" && grep -q 'plasmashell' "$RESULTS" && grep -q '/tmp/ff.png' "$RESULTS" && STATUS=VERIFIED

{
  echo "# Evidence: M1 GUI / desktop stack smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- ISO SHA256: $(awk '{print $1}' "$ROOT/releases/sovereign-home-m1-aarch64.iso.sha256")"
  echo "- Environment: QEMU aarch64 HVF, virtio-gpu, display none, SSH hostfwd :${SSH_PORT}"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M1-GUI-SMOKE"
  echo "- Known limitations: headless virtio-gpu; not a physical display; live ISO not persistence test"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
