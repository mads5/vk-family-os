#!/usr/bin/env bash
# M1 x86_64 live ISO boot smoke on Apple Silicon host (QEMU TCG — no HVF for x86).
# BIOS CDROM boot (UEFI+serial GRUB is unreliable here); SSH identity via lab password.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ISO="${ISO:-$ROOT/releases/sovereign-home-m1-x86_64.iso}"
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
SSH_PORT="${SSH_PORT:-2229}"
MEM="${MEM:-8192}"
SMP="${SMP:-6}"
LOG="$WORKDIR/x86-boot-smoke.log"
SOCK="$WORKDIR/x86-serial.sock"
PIDFILE="$WORKDIR/qemu-x86.pid"
RESULTS="$WORKDIR/x86-boot-smoke-results.txt"
EVIDENCE="$ROOT/tests/evidence/M1-x86_64-boot-smoke.md"
KEEP_QEMU="${KEEP_QEMU:-0}"
# Documented disposable lab password (users/owner) — not for family use.
LAB_PASS="${LAB_PASS:-sovereign-dev}"

mkdir -p "$WORKDIR"
rm -f "$LOG" "$SOCK" "$RESULTS" "$WORKDIR/qemu-x86.err"

if [[ ! -f "$ISO" ]]; then
  echo "Missing $ISO" >&2
  exit 1
fi

if ! command -v expect >/dev/null; then
  echo "FAIL: expect required for lab password SSH on x86 smoke" >&2
  exit 1
fi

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
  pkill -f 'sovereign-m1-x86-boot' 2>/dev/null || true
  kill_port "$SSH_PORT"
  sleep 1
}

SMOKE_STATUS=1
on_exit() {
  local ec=$?
  if [[ "${KEEP_QEMU}" == "1" && -f "$PIDFILE" ]] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "KEEP_QEMU=1 — x86 VM left on :${SSH_PORT} (pidfile $PIDFILE)"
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
  echo "=== M1 x86_64 boot smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "ISO=$(basename "$ISO")"
  echo "SHA256=$(shasum -a 256 "$ISO" | awk '{print $1}')"
  echo "MEM=$MEM"
  echo "ACCEL=tcg"
  echo "BOOT=bios-cdrom"
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
} | tee "$RESULTS"

# Apple Silicon: TCG only for x86_64 guests. Prefer BIOS over EDK2 — GRUB
# graphical/UEFI + serial is flaky; isolinux/BIOS auto-boots the Installer entry.
nohup /opt/homebrew/bin/qemu-system-x86_64 \
  -name sovereign-m1-x86-boot \
  -machine q35,accel=tcg \
  -cpu max \
  -m "$MEM" \
  -smp "$SMP" \
  -cdrom "$ISO" \
  -boot order=d \
  -device virtio-net-pci,netdev=n0 \
  -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22 \
  -display none \
  -chardev socket,id=cons,path=$SOCK,server=on,wait=off,logfile=$LOG,logappend=on \
  -serial chardev:cons \
  -monitor none \
  </dev/null >"$WORKDIR/qemu-x86.err" 2>&1 &
echo $! >"$PIDFILE"
sleep 3
if ! kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
  echo "FAIL: QEMU did not start" | tee -a "$RESULTS"
  cat "$WORKDIR/qemu-x86.err" || true
  SMOKE_STATUS=1
  exit 1
fi
echo "QEMU up pid=$(cat "$PIDFILE")" | tee -a "$RESULTS"

echo "Waiting for OpenSSH on :${SSH_PORT} (TCG often 5–15+ min)..." | tee -a "$RESULTS"
sshd_up=0
# NOTE: do not use loop var `_` — bash overwrites `_` with last arg after each command.
for i in $(seq 1 600); do
  if ! kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "FAIL: QEMU exited early" | tee -a "$RESULTS"
    cat "$WORKDIR/qemu-x86.err" || true
    SMOKE_STATUS=1
    exit 1
  fi
  banner="$( (printf '' | nc -w 2 127.0.0.1 "$SSH_PORT" 2>/dev/null) || true )"
  if printf '%s' "$banner" | grep -q 'OpenSSH'; then
    sshd_up=1
    echo "SSH_BANNER_OK i=$i" | tee -a "$RESULTS"
    break
  fi
  if (( i % 20 == 0 )); then
    echo "wait i=$i logbytes=$(wc -c < "$LOG" 2>/dev/null || echo 0)" | tee -a "$RESULTS"
  fi
  sleep 3
done

if [[ "$sshd_up" -ne 1 ]]; then
  echo "FAIL: SSH banner not seen (TCG timeout)" | tee -a "$RESULTS"
  tail -c 4000 "$LOG" | strings | tail -60 || true
  SMOKE_STATUS=1
  exit 1
fi

# Brief settle — early sshd may reject briefly ("Not allowed at this time")
sleep 15

echo "=== identity ===" | tee -a "$RESULTS"
IDENT_OUT="$(
  SSH_PORT="$SSH_PORT" LAB_PASS="$LAB_PASS" expect <<'EOF'
set timeout 60
set port $env(SSH_PORT)
set pass $env(LAB_PASS)
spawn ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
  -o PreferredAuthentications=password -o PubkeyAuthentication=no \
  -o ConnectTimeout=20 -p $port owner@127.0.0.1 \
  {uname -s; uname -m; uname -r; hostname; grep PRETTY_NAME /etc/os-release; test -f /etc/NIXOS && echo NIXOS_OK; test "$(uname -m)" = x86_64 && echo ARCH_OK; echo X86_BOOT_OK}
expect {
  -re "(?i)password:" { send "$pass\r" }
  timeout { puts stderr "TIMEOUT waiting for password prompt"; exit 1 }
  eof { puts stderr "EOF before password"; exit 1 }
}
expect {
  -re "X86_BOOT_OK" { }
  -re "(?i)permission denied" { puts stderr "AUTH_DENIED"; exit 1 }
  timeout { puts stderr "TIMEOUT waiting for identity"; exit 1 }
}
expect eof
EOF
)"
printf '%s\n' "$IDENT_OUT" | sed 's/\r//' | tee -a "$RESULTS"

if ! grep -q 'X86_BOOT_OK' <<<"$IDENT_OUT" || ! grep -q 'ARCH_OK' <<<"$IDENT_OUT"; then
  echo "FAIL: identity checks" | tee -a "$RESULTS"
  SMOKE_STATUS=1
  exit 1
fi

STATUS=VERIFIED
SMOKE_STATUS=0

{
  echo "# Evidence: M1 x86_64 ISO boot smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- ISO SHA256: $(shasum -a 256 "$ISO" | awk '{print $1}')"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M1-X86-64-BOOT"
  echo "- Method: QEMU \`qemu-system-x86_64\` TCG + BIOS CDROM (no EDK2), live ISO auto-boot, SSH password identity (\`owner\` lab password; \`uname -m=x86_64\`)"
  echo "- Environment: macOS Apple Silicon host, TCG (no x86 HVF), ${MEM}M RAM / ${SMP} SMP, SSH :${SSH_PORT}"
  echo "- Known limitations: emulated TCG (slow); Plasma GUI not asserted; serial console silent without \`console=ttyS0\`; not physical x86 hardware"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
