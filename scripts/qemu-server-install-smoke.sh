#!/usr/bin/env bash
# M13: UEFI clean-disk install of #vm-server, reboot, first-boot identity + marker.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck source=lib/lab-pass.sh
source "$ROOT/scripts/lib/lab-pass.sh"
lab_pass_load
export ARCH="${ARCH:-aarch64}"
export FLAKE_ATTR_OVERRIDE=vm-server
export ISO="${ISO:-$ROOT/releases/sovereign-home-m1-aarch64.iso}"
export DISK="${DISK:-$ROOT/releases/qemu-smoke/m13-server-aarch64.qcow2}"
export SSH_PORT="${SSH_PORT:-2232}"
export WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
export EVIDENCE_OVERRIDE="$ROOT/tests/evidence/M13-server-install-smoke.md"
export MARKER_PREFIX="sovereign-home-m13-server"
export KEEP_QEMU="${KEEP_QEMU:-0}"

# Reuse M11A harness with env overrides via a thin wrapper inline.
# The M11A script hardcodes evidence path — call adapted logic here.

FW="${FW:-/opt/homebrew/share/qemu}"
STAGE="$WORKDIR/flake-stage-m13"
KEY="$WORKDIR/smoke_ed25519"
RESULTS="$WORKDIR/m13-server-install-results.txt"
EVIDENCE="$EVIDENCE_OVERRIDE"
MARKER_CONTENT="${MARKER_PREFIX}-$(date -u +%Y%m%dT%H%M%SZ)"
LOG="$WORKDIR/m13-server-aarch64.log"
SOCK="$WORKDIR/m13-server-aarch64.sock"
PIDFILE="$WORKDIR/m13-server-aarch64.pid"
FLAKE_ATTR=vm-server
QEMU_BIN=/opt/homebrew/bin/qemu-system-aarch64
MEM="${MEM:-8192}"

mkdir -p "$WORKDIR"
[[ -f "$ISO" ]] || { echo "Missing ISO $ISO" >&2; exit 1; }
[[ -f "$KEY" ]] || ssh-keygen -t ed25519 -N '' -f "$KEY" -C 'sovereign-m13' >/dev/null
PUB="$(cat "${KEY}.pub")"

rm -rf "$STAGE"
mkdir -p "$STAGE"
cp -a "$ROOT/flake.nix" "$ROOT/flake.lock" "$STAGE/"
cp -a "$ROOT/modules" "$ROOT/machines" "$ROOT/users" "$STAGE/"

rm -f "$LOG" "$SOCK" "$RESULTS" "$DISK"
qemu-img create -f qcow2 "$DISK" 40G >/dev/null

cleanup_qemu() {
  if [[ -f "$PIDFILE" ]]; then
    kill "$(cat "$PIDFILE")" 2>/dev/null || true
    sleep 1
    kill -KILL "$(cat "$PIDFILE")" 2>/dev/null || true
    rm -f "$PIDFILE"
  fi
  if command -v lsof >/dev/null; then
    for pid in $(lsof -nP -iTCP:"$SSH_PORT" -sTCP:LISTEN -t 2>/dev/null || true); do
      kill "$pid" 2>/dev/null || true
    done
  fi
}

SMOKE_STATUS=1
on_exit() {
  local ec=$?
  cleanup_qemu || true
  if [[ "$SMOKE_STATUS" -ne 0 ]]; then
    exit "$SMOKE_STATUS"
  fi
  exit "$ec"
}
trap on_exit EXIT

ISO_SHA="$(shasum -a 256 "$ISO" | awk '{print $1}')"
{
  echo "=== M13 server install smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "ARCH=$ARCH ISO=$(basename "$ISO") SHA256=$ISO_SHA"
  echo "FLAKE_ATTR=$FLAKE_ATTR DISK=$DISK REV=$(git -C "$ROOT" rev-parse --short HEAD)"
  echo "MARKER=$MARKER_CONTENT"
} | tee "$RESULTS"

cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-m13-aarch64.fd"
cleanup_qemu || true
rm -f "$SOCK"
nohup "$QEMU_BIN" -name sovereign-m13-server \
  -machine virt,accel=hvf,highmem=on -cpu host -m "$MEM" -smp 4 \
  -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
  -drive if=pflash,format=raw,file="$WORKDIR/vars-m13-aarch64.fd" \
  -drive if=none,id=vd0,file="$DISK",format=qcow2 \
  -device virtio-blk-pci,drive=vd0 \
  -device virtio-net-pci,netdev=n0 \
  -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22 \
  -virtfs local,path="$STAGE",mount_tag=hostrepo,security_model=none,id=hostrepo,readonly=on \
  -device virtio-gpu-pci -display none \
  -chardev socket,id=cons,path="$SOCK",server=on,wait=off,logfile="$LOG",logappend=on \
  -serial chardev:cons -monitor none \
  -cdrom "$ISO" -boot order=d \
  </dev/null >"$WORKDIR/m13-qemu.err" 2>&1 &
echo $! >"$PIDFILE"
sleep 3
kill -0 "$(cat "$PIDFILE")" || { echo "FAIL: QEMU"; cat "$WORKDIR/m13-qemu.err"; exit 1; }

echo "Waiting for live..." | tee -a "$RESULTS"
for i in $(seq 1 400); do
  if grep -a -qE 'nixos@sovereign-live|sovereign-live login:' "$LOG" 2>/dev/null; then sleep 8; break; fi
  if (printf '' | nc -w 1 127.0.0.1 "$SSH_PORT" 2>/dev/null | grep -q OpenSSH); then sleep 5; break; fi
  sleep 3
done

# serial inject key (best effort)
if command -v socat >/dev/null && [[ -S "$SOCK" ]]; then
  printf '%s' $'mkdir -p ~/.ssh && chmod 700 ~/.ssh\n' | socat - "UNIX-CONNECT:$SOCK" || true
  sleep 1
  printf '%s' "printf '%s\\n' '${PUB}' > ~/.ssh/authorized_keys"$'\n' | socat - "UNIX-CONNECT:$SOCK" || true
  sleep 1
  printf '%s' $'chmod 600 ~/.ssh/authorized_keys; sudo systemctl restart sshd; echo SSH_INJECT_DONE\n' | socat - "UNIX-CONNECT:$SOCK" || true
  sleep 6
fi

ssh_opts=(-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o ConnectTimeout=5 -i "$KEY" -p "$SSH_PORT")
for i in $(seq 1 60); do
  if ssh "${ssh_opts[@]}" nixos@127.0.0.1 true 2>/dev/null; then LIVE_USER=nixos; break; fi
  if ssh "${ssh_opts[@]}" owner@127.0.0.1 true 2>/dev/null; then LIVE_USER=owner; break; fi
  sleep 5
done
[[ -n "${LIVE_USER:-}" ]] || { echo "FAIL: SSH live"; exit 1; }
echo "LIVE_USER=$LIVE_USER" | tee -a "$RESULTS"

ssh "${ssh_opts[@]}" "${LIVE_USER}@127.0.0.1" "bash -s" <<EOS | tee -a "$RESULTS"
set -euo pipefail
sudo mkdir -p /mnt-host
mountpoint -q /mnt-host || sudo mount -t 9p -o trans=virtio,version=9p2000.L hostrepo /mnt-host
sudo wipefs -a /dev/vda || true
sudo parted --script /dev/vda -- mklabel gpt
sudo parted --script /dev/vda -- mkpart ESP fat32 1MiB 512MiB
sudo parted --script /dev/vda -- set 1 esp on
sudo parted --script /dev/vda -- mkpart primary ext4 512MiB 100%
sudo mkfs.fat -F32 -n ESP /dev/vda1
sudo mkfs.ext4 -F -L nixos /dev/vda2
sudo mkdir -p /mnt
sudo mount /dev/disk/by-label/nixos /mnt
sudo mkdir -p /mnt/boot
sudo mount /dev/disk/by-label/ESP /mnt/boot
# Prefer 9p host flake (current tree). Bundled ISO flake may predate #vm-server.
sudo mkdir -p /etc/sovereign-home
sudo ln -sfn /mnt-host /etc/sovereign-home/flake
if command -v sovereign-install >/dev/null; then
  echo USING_SOVEREIGN_INSTALL=1
  echo 'NOTE: flake source forced to 9p hostrepo; ISO bundle may lack vm-server until rebuild'
  export SOVEREIGN_FLAKE_ATTR=vm-server
  sudo -E sovereign-install /mnt
else
  echo USING_SOVEREIGN_INSTALL=0
  sudo nixos-install --flake "/mnt-host#vm-server" --root /mnt --no-channel-copy --no-root-passwd -v
fi
sudo mkdir -p /mnt/home/owner/.ssh /mnt/home/owner/SovereignHome/Daily
sudo chmod 700 /mnt/home/owner/.ssh
echo '$MARKER_CONTENT' | sudo tee /mnt/home/owner/SovereignHome/Daily/m13-marker.txt >/dev/null
echo INSTALL_OK
EOS

ssh "${ssh_opts[@]}" "${LIVE_USER}@127.0.0.1" "echo '${PUB}' | sudo tee /mnt/home/owner/.ssh/authorized_keys >/dev/null && sudo chmod 600 /mnt/home/owner/.ssh/authorized_keys && (sudo chown -R 1000:100 /mnt/home/owner || sudo chown -R 1000:1000 /mnt/home/owner)"

grep -q INSTALL_OK "$RESULTS" || { echo "FAIL: install"; exit 1; }

ssh "${ssh_opts[@]}" "${LIVE_USER}@127.0.0.1" 'sudo poweroff' 2>/dev/null || true
sleep 5
cleanup_qemu || true
sleep 2
# Keep EFI vars from install (do not reset or boot entries are lost).
rm -f "$SOCK"
nohup "$QEMU_BIN" -name sovereign-m13-server \
  -machine virt,accel=hvf,highmem=on -cpu host -m "$MEM" -smp 4 \
  -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
  -drive if=pflash,format=raw,file="$WORKDIR/vars-m13-aarch64.fd" \
  -drive if=none,id=vd0,file="$DISK",format=qcow2 \
  -device virtio-blk-pci,drive=vd0 \
  -device virtio-net-pci,netdev=n0 \
  -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22 \
  -display none \
  -chardev socket,id=cons,path="$SOCK",server=on,wait=off,logfile="$LOG",logappend=on \
  -serial chardev:cons -monitor none \
  -boot order=c \
  </dev/null >"$WORKDIR/m13-qemu.err" 2>&1 &
echo $! >"$PIDFILE"
sleep 3

echo "=== Phase 2: boot installed server (no ISO) ===" | tee -a "$RESULTS"
# Wait for SSH port / serial login, then inject key via serial (PasswordAuthentication=no).
for i in $(seq 1 120); do
  if ssh "${ssh_opts[@]}" owner@127.0.0.1 true 2>/dev/null; then break; fi
  if [[ -S "$SOCK" ]] && command -v socat >/dev/null; then
    if grep -a -qE 'sovereign-server login:|owner@sovereign-server' "$LOG" 2>/dev/null; then
      printf '%s' 'owner'$'\n' | socat - "UNIX-CONNECT:$SOCK" || true
      sleep 1
      printf '%s' "${LAB_PASS}"$'\n' | socat - "UNIX-CONNECT:$SOCK" || true
      sleep 2
      printf '%s' 'mkdir -p ~/.ssh && chmod 700 ~/.ssh'$'\n' | socat - "UNIX-CONNECT:$SOCK" || true
      sleep 1
      printf '%s' "printf '%s\\n' '${PUB}' > ~/.ssh/authorized_keys"$'\n' | socat - "UNIX-CONNECT:$SOCK" || true
      sleep 1
      printf '%s' 'chmod 600 ~/.ssh/authorized_keys; echo SSH_INJECT_DONE'$'\n' | socat - "UNIX-CONNECT:$SOCK" || true
      sleep 3
    fi
  fi
  sleep 3
done

ssh "${ssh_opts[@]}" owner@127.0.0.1 true 2>/dev/null || {
  echo "FAIL: SSH owner after disk boot" | tee -a "$RESULTS"
  tail -c 4000 "$LOG" | strings | tail -40 || true
  exit 1
}

ssh "${ssh_opts[@]}" owner@127.0.0.1 "bash -s" <<EOS | tee -a "$RESULTS"
set -euo pipefail
hostname
uname -m
test -f /etc/sovereign-home/machine-identity.json && cat /etc/sovereign-home/machine-identity.json
grep -q server /etc/sovereign-home/machine-identity.json && echo FIRST_BOOT_OK
grep -q '$MARKER_CONTENT' /home/owner/SovereignHome/Daily/m13-marker.txt && echo MARKER_OK
test -d /var/lib/sovereign-home/server && echo SERVER_ROOT_OK
systemctl is-enabled tailscaled >/dev/null && echo TAILSCALED_ENABLED || systemctl is-active tailscaled >/dev/null && echo TAILSCALED_ACTIVE || echo TAILSCALE_PRESENT_CHECK
EOS

grep -q FIRST_BOOT_OK "$RESULTS" || { echo "FAIL: first-boot"; exit 1; }
grep -q MARKER_OK "$RESULTS" || { echo "FAIL: marker"; exit 1; }

SMOKE_STATUS=0
{
  echo "# Evidence: M13 server UEFI install + first-boot"
  echo
  echo "- Status: **VERIFIED**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- ISO SHA256: $ISO_SHA"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M13-SERVER-INSTALL"
  echo "- Method: QEMU UEFI HVF, clean qcow2, install #vm-server, reboot without ISO"
  echo "- Known limitations: family cloud .ready not enabled in this smoke; Tailscale auth NOT VERIFIED; physical NOT TESTED"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"
echo "STATUS=VERIFIED Evidence=$EVIDENCE"
