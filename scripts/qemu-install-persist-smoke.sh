#!/usr/bin/env bash
# M1 installed-disk persistence smoke (no Calamares GUI).
# Boot live ISO + empty qcow2 → CLI nixos-install from flake → reboot from disk →
# write marker → reboot → verify marker.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck source=lib/lab-pass.sh
source "$ROOT/scripts/lib/lab-pass.sh"
lab_pass_load
ISO="${ISO:-$ROOT/releases/sovereign-home-m1-aarch64.iso}"
FW="${FW:-/opt/homebrew/share/qemu}"
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
DISK="${DISK:-$WORKDIR/persist-disk.qcow2}"
SSH_PORT="${SSH_PORT:-2223}"
MEM="${MEM:-6144}"
LOG="$WORKDIR/persist-smoke.log"
SOCK="$WORKDIR/persist-serial.sock"
KEY="$WORKDIR/smoke_ed25519"
RESULTS="$WORKDIR/persist-smoke-results.txt"
EVIDENCE="$ROOT/tests/evidence/M1-2026-12-15-persist-smoke.md"
STAGE="$WORKDIR/flake-stage"
MARKER_CONTENT="sovereign-home-m1-persist-$(date -u +%Y%m%dT%H%M%SZ)"

mkdir -p "$WORKDIR"
rm -f "$LOG" "$SOCK" "$WORKDIR/qemu-persist.pid" "$RESULTS"
cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-persist.fd"

if [[ ! -f "$ISO" ]]; then
  echo "FAIL: missing ISO at $ISO"
  exit 1
fi

if [[ ! -f "$KEY" ]]; then
  ssh-keygen -t ed25519 -N '' -f "$KEY" -C 'sovereign-m1-smoke' >/dev/null
fi
PUB="$(cat "${KEY}.pub")"

# Minimal flake tree for 9p (exclude multi-GB ISOs)
rm -rf "$STAGE"
mkdir -p "$STAGE"
cp -a "$ROOT/flake.nix" "$ROOT/flake.lock" "$STAGE/"
cp -a "$ROOT/modules" "$ROOT/machines" "$ROOT/users" "$STAGE/"

if [[ ! -f "$DISK" ]]; then
  qemu-img create -f qcow2 "$DISK" 40G >/dev/null
fi

cleanup() {
  if [[ -f "$WORKDIR/qemu-persist.pid" ]]; then
    kill "$(cat "$WORKDIR/qemu-persist.pid")" 2>/dev/null || true
    sleep 1
    kill -KILL "$(cat "$WORKDIR/qemu-persist.pid")" 2>/dev/null || true
    rm -f "$WORKDIR/qemu-persist.pid"
  fi
}
trap cleanup EXIT

serial_send() {
  printf '%s' "$1" | socat - "UNIX-CONNECT:$SOCK"
}

start_qemu() {
  local boot_mode="$1" # live | disk
  cleanup || true
  rm -f "$SOCK"
  local -a extra=()
  if [[ "$boot_mode" == "live" ]]; then
    extra+=(-cdrom "$ISO" -boot order=d)
  else
    extra+=(-boot order=c)
  fi

  /opt/homebrew/bin/qemu-system-aarch64 \
    -name sovereign-m1-persist \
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
    -chardev socket,id=cons,path="$SOCK",server=on,wait=off,logfile="$LOG",logappend=on \
    -serial chardev:cons \
    -monitor none \
    "${extra[@]}" \
    >/dev/null 2>&1 &
  echo $! >"$WORKDIR/qemu-persist.pid"
}

wait_boot_prompt() {
  local mode="${1:-live}" # live | disk
  echo "Waiting for guest shell ($mode)..."
  for _ in $(seq 1 120); do
    if [[ "$mode" == "live" ]]; then
      if grep -a -q 'nixos@sovereign-live' "$LOG" 2>/dev/null; then
        sleep 8
        return 0
      fi
    else
      if grep -a -q 'sovereign-vm login:|owner@sovereign-vm' "$LOG" 2>/dev/null; then
        sleep 8
        return 0
      fi
    fi
    sleep 2
  done
  echo "FAIL: boot prompt not seen" | tee -a "$RESULTS"
  tail -80 "$LOG" || true
  return 1
}

inject_live_ssh() {
  echo "Injecting SSH key via serial (live user nixos)..."
  # Clear any partial input; use overwrite so repeated runs stay idempotent
  serial_send $'\n'
  sleep 1
  serial_send 'mkdir -p ~/.ssh && chmod 700 ~/.ssh'$'\n'
  sleep 1
  serial_send "printf '%s\\n' '${PUB}' > ~/.ssh/authorized_keys"$'\n'
  sleep 1
  serial_send 'chmod 600 ~/.ssh/authorized_keys'$'\n'
  sleep 1
  serial_send 'sudo systemctl restart sshd || sudo systemctl start sshd; echo SSH_INJECT_DONE'$'\n'
  sleep 5
}

ssh_as() {
  local user="$1"
  shift
  ssh -i "$KEY" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
    -o IdentitiesOnly=yes -o ConnectTimeout=5 -p "$SSH_PORT" \
    "${user}@127.0.0.1" "$@"
}

wait_ssh() {
  local user="$1"
  echo "Waiting for SSH as ${user}@:${SSH_PORT}..."
  for _ in $(seq 1 60); do
    if ssh_as "$user" 'echo SSH_OK' 2>/dev/null | grep -q SSH_OK; then
      return 0
    fi
    sleep 2
  done
  echo "FAIL: SSH as $user not reachable" | tee -a "$RESULTS"
  tail -100 "$LOG" || true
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
  echo "=== persist smoke start $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "ISO=$(basename "$ISO")"
  echo "DISK=$DISK"
  echo "MARKER=$MARKER_CONTENT"
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
} | tee "$RESULTS"

echo "=== Phase 1: live install into qcow2 ==="
start_qemu live
wait_boot_prompt live
inject_live_ssh
wait_ssh nixos

ssh_as nixos 'bash -s' <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
echo "=== guest uname ==="
uname -a
echo "=== mount flake stage ==="
sudo mkdir -p /mnt-host
if ! mountpoint -q /mnt-host; then
  sudo mount -t 9p -o trans=virtio,version=9p2000.L hostrepo /mnt-host
fi
ls /mnt-host/flake.nix /mnt-host/machines/vm-dev/default.nix

echo "=== partition /dev/vda ==="
# Fresh disk only — wipe GPT for disposable smoke disk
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

echo "=== nixos-install #vm-dev (may take long) ==="
sudo nixos-install --flake /mnt-host#vm-dev --no-root-passwd --no-channel-copy -v

echo "=== prepare owner .ssh for key inject ==="
sudo mkdir -p /mnt/home/owner/.ssh
sudo chmod 700 /mnt/home/owner/.ssh
sync
echo "INSTALL_OK"
EOS

# Inject smoke pubkey from host (quoted heredoc above cannot expand PUB)
ssh_as nixos "echo '${PUB}' | sudo tee /mnt/home/owner/.ssh/authorized_keys >/dev/null && sudo chmod 600 /mnt/home/owner/.ssh/authorized_keys && (sudo chown -R 1000:100 /mnt/home/owner || sudo chown -R 1000:1000 /mnt/home/owner)"

if ! grep -q 'INSTALL_OK' "$RESULTS"; then
  echo "FAIL: nixos-install did not complete" | tee -a "$RESULTS"
  exit 1
fi

guest_shutdown nixos
sleep 3

echo "=== Phase 2: boot installed disk ==="
# Truncate log section marker
echo "=== disk boot $(date -u +%Y-%m-%dT%H:%M:%SZ) ===" >>"$LOG"
start_qemu disk
wait_boot_prompt disk
sleep 5
if ! wait_ssh owner; then
  echo "Attempting serial assist for sshd..." | tee -a "$RESULTS"
  serial_send $'\n'
  sleep 1
  serial_send 'owner\n'
  sleep 1
  serial_send "${LAB_PASS}\n"
  sleep 2
  serial_send 'mkdir -p ~/.ssh && chmod 700 ~/.ssh\n'
  sleep 1
  serial_send "printf '%s\\n' '${PUB}' > ~/.ssh/authorized_keys\n"
  sleep 1
  serial_send 'chmod 600 ~/.ssh/authorized_keys\n'
  sleep 1
  serial_send 'sudo systemctl start sshd || true\n'
  sleep 3
  wait_ssh owner
fi

ssh_as owner env "MARKER_CONTENT=$MARKER_CONTENT" bash -s <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
echo "=== installed identity ==="
hostname
grep PRETTY_NAME /etc/os-release
test -f /etc/NIXOS
printf '%s\n' "$MARKER_CONTENT" > ~/sovereign-persist-marker.txt
sync
cat ~/sovereign-persist-marker.txt
echo "MARKER_WRITTEN"
EOS

guest_shutdown owner
sleep 3

echo "=== Phase 3: reboot and verify marker ==="
echo "=== disk reboot verify $(date -u +%Y-%m-%dT%H:%M:%SZ) ===" >>"$LOG"
start_qemu disk
wait_boot_prompt disk
sleep 5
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
if grep -q 'INSTALL_OK' "$RESULTS" && grep -q 'PERSIST_OK' "$RESULTS"; then
  STATUS=VERIFIED
fi

{
  echo "# Evidence: M1 installed-disk persistence smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- ISO SHA256: $(awk '{print $1}' "$ROOT/releases/sovereign-home-m1-aarch64.iso.sha256")"
  echo "- Method: live ISO → CLI \`nixos-install --flake #vm-dev\` → qcow2 reboot ×2"
  echo "- Environment: QEMU aarch64 HVF, virtio disk, 9p flake stage, SSH hostfwd :${SSH_PORT}"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M1-PERSIST-SMOKE"
  echo "- Known limitations: not Calamares GUI install; not physical disk; OrbStack builder not required for this test"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
[[ "$STATUS" == "VERIFIED" ]]
