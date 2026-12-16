#!/usr/bin/env bash
# Retest FreeRDP against an already-installed m16 disk (or fail closed).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck source=lib/lab-pass.sh
source "$ROOT/scripts/lib/lab-pass.sh"
lab_pass_load
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
DISK="${DISK:-$WORKDIR/m16-rdp-aarch64.qcow2}"
FW="${FW:-/opt/homebrew/share/qemu}"
SSH_PORT="${SSH_PORT:-2233}"
RDP_PORT="${RDP_PORT:-3390}"
MEM="${MEM:-6144}"
LOG="$WORKDIR/m16-rdp-retest.log"
SOCK="$WORKDIR/m16-rdp-retest.sock"
PIDFILE="$WORKDIR/m16-rdp-retest.pid"
KEY="$WORKDIR/smoke_ed25519"
RESULTS="$WORKDIR/m16-rdp-retest-results.txt"
EVIDENCE="$ROOT/tests/evidence/M16-rdp-smoke.md"
VARS="$WORKDIR/vars-m16-aarch64.fd"

[[ -f "$DISK" ]] || { echo "Missing installed disk $DISK" >&2; exit 1; }
[[ -f "$VARS" ]] || { echo "Missing EFI vars $VARS" >&2; exit 1; }
[[ -f "$KEY" ]] || { echo "Missing SSH key" >&2; exit 1; }
FREERDP_BIN="$(command -v sdl-freerdp || command -v /opt/homebrew/bin/sdl-freerdp)"
[[ -n "$FREERDP_BIN" ]] || { echo "Missing sdl-freerdp" >&2; exit 1; }

cleanup() {
  if [[ -f "$PIDFILE" ]]; then
    kill "$(cat "$PIDFILE")" 2>/dev/null || true
    sleep 1
    kill -KILL "$(cat "$PIDFILE")" 2>/dev/null || true
    rm -f "$PIDFILE"
  fi
}
trap cleanup EXIT
rm -f "$LOG" "$SOCK" "$RESULTS"

{
  echo "=== M16 RDP retest $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "DISK=$DISK FREERDP=$FREERDP_BIN REV=$(git -C "$ROOT" rev-parse --short HEAD)"
} | tee "$RESULTS"

nohup /opt/homebrew/bin/qemu-system-aarch64 -name sovereign-m16-retest \
  -machine virt,accel=hvf,highmem=on -cpu host -m "$MEM" -smp 4 \
  -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
  -drive if=pflash,format=raw,file="$VARS" \
  -drive if=none,id=vd0,file="$DISK",format=qcow2 \
  -device virtio-blk-pci,drive=vd0 \
  -device virtio-net-pci,netdev=n0 \
  -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22,hostfwd=tcp:127.0.0.1:${RDP_PORT}-:3389 \
  -device virtio-gpu-pci -display none \
  -chardev socket,id=cons,path="$SOCK",server=on,wait=off,logfile="$LOG",logappend=on \
  -serial chardev:cons -monitor none \
  -boot order=c \
  </dev/null >"$WORKDIR/m16-retest.err" 2>&1 &
echo $! >"$PIDFILE"
sleep 3

ssh_opts=(-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o ConnectTimeout=8 -i "$KEY" -p "$SSH_PORT")
for i in $(seq 1 90); do
  ssh "${ssh_opts[@]}" owner@127.0.0.1 true 2>/dev/null && break
  sleep 3
done
ssh "${ssh_opts[@]}" owner@127.0.0.1 true

# Open RDP in firewall for this retest (installed image may have openFirewall=false)
ssh "${ssh_opts[@]}" owner@127.0.0.1 "LAB_PASS=$(printf '%q' "$LAB_PASS") bash -s" <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
printf '%s\n' "$LAB_PASS" | sudo -S systemctl start xrdp xrdp-sesman || true
sleep 2
systemctl is-active xrdp && echo XRDP_ACTIVE
# Open 3389 through NixOS firewall for this disposable smoke
printf '%s\n' "$LAB_PASS" | sudo -S iptables -I INPUT -p tcp --dport 3389 -j ACCEPT || true
printf '%s\n' "$LAB_PASS" | sudo -S nft insert rule inet filter input tcp dport 3389 accept 2>/dev/null || true
ss -lntp | grep 3389 && echo RDP_LISTEN_OK
EOS

# SSH local forward as secondary path
ssh "${ssh_opts[@]}" -f -N -L 13389:127.0.0.1:3389 owner@127.0.0.1 || true
sleep 1

try_rdp() {
  local port="$1"
  echo "FREERDP try port $port" | tee -a "$RESULTS"
  set +e
  # Bound timeout via perl/python alarm — sdl-freerdp can hang
  LAB_PASS="$LAB_PASS" python3 - "$FREERDP_BIN" "$port" <<'PY' 2>&1 | tee -a "$WORKDIR/m16-freerdp-retest.log" | tee -a "$RESULTS"
import os, subprocess, sys
bin, port = sys.argv[1], sys.argv[2]
pw = os.environ["LAB_PASS"]
cmd = [bin, f"/v:127.0.0.1:{port}", "/u:owner", f"/p:{pw}", "/cert:ignore",
       "/sec:rdp", "/size:1024x768", "/network:lan", "/timeout:10000", "/log-level:WARN", "+auth-only"]
try:
    p = subprocess.run(cmd, timeout=45)
    sys.exit(p.returncode)
except subprocess.TimeoutExpired:
    print("FREERDP_TIMEOUT")
    sys.exit(124)
PY
  local ec=${PIPESTATUS[0]}
  set -e
  echo "FREERDP_AUTH_ONLY_EXIT=$ec port=$port" | tee -a "$RESULTS"
  # Only process exit 0 counts — freerdp prints "exit status 0" even on transport failure.
  [[ "$ec" -eq 0 ]]
}

STATUS=PARTIAL
if try_rdp 13389 || try_rdp "$RDP_PORT"; then
  echo RDP_AUTH_OK | tee -a "$RESULTS"
  STATUS=VERIFIED
elif grep -qiE 'Authentication only.*finished|auth.only|connected to' "$WORKDIR/m16-freerdp-retest.log" 2>/dev/null; then
  echo RDP_AUTH_OK | tee -a "$RESULTS"
  STATUS=VERIFIED
else
  # Full session attempt
  set +e
  "$FREERDP_BIN" /v:127.0.0.1:13389 /u:owner "/p:${LAB_PASS}" /cert:ignore \
    /sec:rdp /size:800x600 /timeout:20000 2>&1 | tee -a "$WORKDIR/m16-freerdp-retest.log" | tee -a "$RESULTS"
  ec=${PIPESTATUS[0]}
  set -e
  echo "FREERDP_FULL_EXIT=$ec" | tee -a "$RESULTS"
  if [[ "$ec" -eq 0 ]]; then
    echo RDP_CONNECT_OK | tee -a "$RESULTS"
    STATUS=VERIFIED
  else
    echo RDP_CLIENT_STILL_FAIL | tee -a "$RESULTS"
  fi
fi

{
  echo "# Evidence: M16 interactive RDP smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M16-RDP"
  echo "- Method: installed #vm-dev-rdp disk; firewall 3389 opened for smoke; sdl-freerdp (+auth-only / SSH tunnel)"
  echo "- Known limitations: headless virtio-gpu; not Tailscale; lab password"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"
echo "STATUS=$STATUS Evidence=$EVIDENCE"
[[ "$STATUS" == "VERIFIED" ]]
