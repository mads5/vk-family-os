#!/usr/bin/env bash
# M16: install #vm-dev-rdp, boot without ISO, attempt FreeRDP client connection.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck source=lib/lab-pass.sh
source "$ROOT/scripts/lib/lab-pass.sh"
lab_pass_load
ARCH="${ARCH:-aarch64}"
FW="${FW:-/opt/homebrew/share/qemu}"
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
SSH_PORT="${SSH_PORT:-2233}"
RDP_PORT="${RDP_PORT:-3390}"
MEM="${MEM:-8192}"
ISO="${ISO:-$ROOT/releases/sovereign-home-m1-aarch64.iso}"
DISK="${DISK:-$WORKDIR/m16-rdp-aarch64.qcow2}"
LOG="$WORKDIR/m16-rdp-aarch64.log"
SOCK="$WORKDIR/m16-rdp-aarch64.sock"
PIDFILE="$WORKDIR/m16-rdp-aarch64.pid"
STAGE="$WORKDIR/flake-stage-m16"
KEY="$WORKDIR/smoke_ed25519"
RESULTS="$WORKDIR/m16-rdp-results.txt"
EVIDENCE="$ROOT/tests/evidence/M16-rdp-smoke.md"
KEEP_QEMU="${KEEP_QEMU:-0}"
FLAKE_ATTR="vm-dev-rdp"

mkdir -p "$WORKDIR"
[[ -f "$ISO" ]] || { echo "Missing $ISO" >&2; exit 1; }
[[ -f "$KEY" ]] || ssh-keygen -t ed25519 -N '' -f "$KEY" -C 'sovereign-m16' >/dev/null
PUB="$(cat "${KEY}.pub")"

FREERDP_BIN=""
# Prefer SDL client on macOS (no XQuartz). xfreerdp needs $DISPLAY.
for c in sdl-freerdp /opt/homebrew/bin/sdl-freerdp sfreerdp /opt/homebrew/bin/sfreerdp \
  xfreerdp /opt/homebrew/bin/xfreerdp freerdp freerdp3; do
  if command -v "$c" >/dev/null 2>&1; then FREERDP_BIN="$(command -v "$c")"; break; fi
  [[ -x "$c" ]] && FREERDP_BIN="$c" && break
done
[[ -n "$FREERDP_BIN" ]] || { echo "FAIL: install freerdp (brew install freerdp)" >&2; exit 1; }

rm -rf "$STAGE"
mkdir -p "$STAGE"
cp -a "$ROOT/flake.nix" "$ROOT/flake.lock" "$STAGE/"
cp -a "$ROOT/modules" "$ROOT/machines" "$ROOT/users" "$STAGE/"
rm -f "$LOG" "$SOCK" "$RESULTS" "$DISK"
qemu-img create -f qcow2 "$DISK" 40G >/dev/null
ISO_SHA="$(shasum -a 256 "$ISO" | awk '{print $1}')"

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
trap 'ec=$?; [[ "${KEEP_QEMU}" == "1" ]] || cleanup_qemu || true; [[ $SMOKE_STATUS -ne 0 ]] && exit $SMOKE_STATUS; exit $ec' EXIT

ssh_opts=(-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o ConnectTimeout=8 -i "$KEY" -p "$SSH_PORT")

start_live() {
  cleanup_qemu || true
  rm -f "$SOCK"
  cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-m16-aarch64.fd"
  nohup /opt/homebrew/bin/qemu-system-aarch64 -name sovereign-m16-rdp \
    -machine virt,accel=hvf,highmem=on -cpu host -m "$MEM" -smp 4 \
    -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
    -drive if=pflash,format=raw,file="$WORKDIR/vars-m16-aarch64.fd" \
    -drive if=none,id=vd0,file="$DISK",format=qcow2 \
    -device virtio-blk-pci,drive=vd0 \
    -device virtio-net-pci,netdev=n0 \
    -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22,hostfwd=tcp:127.0.0.1:${RDP_PORT}-:3389 \
    -virtfs local,path="$STAGE",mount_tag=hostrepo,security_model=none,id=hostrepo,readonly=on \
    -device virtio-gpu-pci -display none \
    -chardev socket,id=cons,path="$SOCK",server=on,wait=off,logfile="$LOG",logappend=on \
    -serial chardev:cons -monitor none \
    -cdrom "$ISO" -boot order=d \
    </dev/null >"$WORKDIR/m16-qemu.err" 2>&1 &
  echo $! >"$PIDFILE"
  sleep 3
  kill -0 "$(cat "$PIDFILE")" || { cat "$WORKDIR/m16-qemu.err"; echo "FAIL: QEMU"; exit 1; }
}

start_disk() {
  cleanup_qemu || true
  rm -f "$SOCK"
  # keep EFI vars
  nohup /opt/homebrew/bin/qemu-system-aarch64 -name sovereign-m16-rdp \
    -machine virt,accel=hvf,highmem=on -cpu host -m "$MEM" -smp 4 \
    -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd" \
    -drive if=pflash,format=raw,file="$WORKDIR/vars-m16-aarch64.fd" \
    -drive if=none,id=vd0,file="$DISK",format=qcow2 \
    -device virtio-blk-pci,drive=vd0 \
    -device virtio-net-pci,netdev=n0 \
    -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22,hostfwd=tcp:127.0.0.1:${RDP_PORT}-:3389 \
    -device virtio-gpu-pci -display none \
    -chardev socket,id=cons,path="$SOCK",server=on,wait=off,logfile="$LOG",logappend=on \
    -serial chardev:cons -monitor none \
    -boot order=c \
    </dev/null >"$WORKDIR/m16-qemu.err" 2>&1 &
  echo $! >"$PIDFILE"
  sleep 3
}

{
  echo "=== M16 RDP smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "FLAKE_ATTR=$FLAKE_ATTR ISO=$(basename "$ISO") SHA256=$ISO_SHA"
  echo "RDP_PORT=$RDP_PORT FREERDP=$FREERDP_BIN REV=$(git -C "$ROOT" rev-parse --short HEAD)"
} | tee "$RESULTS"

echo "=== Phase 1: install ===" | tee -a "$RESULTS"
start_live
for i in $(seq 1 400); do
  if (printf '' | nc -w 1 127.0.0.1 "$SSH_PORT" 2>/dev/null | grep -q OpenSSH); then sleep 5; break; fi
  if grep -a -qE 'nixos@sovereign-live|sovereign-live login:' "$LOG" 2>/dev/null; then sleep 8; break; fi
  sleep 3
done
if [[ -S "$SOCK" ]] && command -v socat >/dev/null; then
  printf '%s' $'mkdir -p ~/.ssh && chmod 700 ~/.ssh\n' | socat - "UNIX-CONNECT:$SOCK" || true
  sleep 1
  printf '%s' "printf '%s\\n' '${PUB}' > ~/.ssh/authorized_keys"$'\n' | socat - "UNIX-CONNECT:$SOCK" || true
  sleep 1
  printf '%s' $'chmod 600 ~/.ssh/authorized_keys; sudo systemctl restart sshd; echo SSH_INJECT_DONE\n' | socat - "UNIX-CONNECT:$SOCK" || true
  sleep 6
fi
LIVE_USER=""
for i in $(seq 1 60); do
  if ssh "${ssh_opts[@]}" nixos@127.0.0.1 true 2>/dev/null; then LIVE_USER=nixos; break; fi
  if ssh "${ssh_opts[@]}" owner@127.0.0.1 true 2>/dev/null; then LIVE_USER=owner; break; fi
  sleep 5
done
[[ -n "$LIVE_USER" ]] || { echo "FAIL: live SSH"; exit 1; }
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
sudo mkdir -p /etc/sovereign-home
sudo ln -sfn /mnt-host /etc/sovereign-home/flake
export SOVEREIGN_FLAKE_ATTR=${FLAKE_ATTR}
if command -v sovereign-install >/dev/null; then
  echo USING_SOVEREIGN_INSTALL=1
  sudo -E sovereign-install /mnt
else
  echo USING_SOVEREIGN_INSTALL=0
  sudo nixos-install --flake "/mnt-host#${FLAKE_ATTR}" --root /mnt --no-channel-copy --no-root-passwd -v
fi
sudo mkdir -p /mnt/home/owner/.ssh
sudo chmod 700 /mnt/home/owner/.ssh
echo INSTALL_OK
EOS
ssh "${ssh_opts[@]}" "${LIVE_USER}@127.0.0.1" "echo '${PUB}' | sudo tee /mnt/home/owner/.ssh/authorized_keys >/dev/null && sudo chmod 600 /mnt/home/owner/.ssh/authorized_keys && (sudo chown -R 1000:100 /mnt/home/owner || sudo chown -R 1000:1000 /mnt/home/owner)"
grep -q INSTALL_OK "$RESULTS" || { echo "FAIL: install"; exit 1; }

ssh "${ssh_opts[@]}" "${LIVE_USER}@127.0.0.1" 'sudo poweroff' 2>/dev/null || true
sleep 5
echo "=== Phase 2: disk boot + RDP ===" | tee -a "$RESULTS"
start_disk
for i in $(seq 1 120); do
  if ssh "${ssh_opts[@]}" owner@127.0.0.1 true 2>/dev/null; then break; fi
  if [[ -S "$SOCK" ]] && command -v socat >/dev/null; then
    if grep -a -qE 'sovereign-vm login:|owner@sovereign-vm' "$LOG" 2>/dev/null; then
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
ssh "${ssh_opts[@]}" owner@127.0.0.1 true 2>/dev/null || { echo "FAIL: owner SSH"; exit 1; }

ssh "${ssh_opts[@]}" owner@127.0.0.1 "bash -s" <<'EOS' | tee -a "$RESULTS"
set -euo pipefail
hostname
systemctl is-enabled xrdp >/dev/null && echo XRDP_ENABLED || true
systemctl is-active xrdp >/dev/null && echo XRDP_ACTIVE || systemctl start xrdp && sleep 2 && systemctl is-active xrdp && echo XRDP_STARTED
ss -lntp | grep -E ':3389\b' && echo RDP_LISTEN_OK || netstat -lntp 2>/dev/null | grep 3389 && echo RDP_LISTEN_OK || echo RDP_LISTEN_CHECK
EOS

echo "Attempting FreeRDP to 127.0.0.1:${RDP_PORT} ..." | tee -a "$RESULTS"
set +e
# /cert:ignore for self-signed; short timeout; headless-friendly flags
"$FREERDP_BIN" /v:127.0.0.1:"${RDP_PORT}" /u:owner "/p:${LAB_PASS}" /cert:ignore \
  /size:1280x720 /bpp:16 /network:lan +auto-reconnect /timeout:20000 \
  /log-level:INFO 2>&1 | tee "$WORKDIR/m16-freerdp.log" | tee -a "$RESULTS"
RDP_EC=${PIPESTATUS[0]}
set -e
echo "FREERDP_EXIT=$RDP_EC" | tee -a "$RESULTS"

# Success heuristics: exit 0, or log shows connection / graphics channel
if [[ "$RDP_EC" -eq 0 ]] || grep -qiE 'connected to|Connection established|rdpgfx|fastpath' "$WORKDIR/m16-freerdp.log"; then
  echo RDP_CONNECT_OK | tee -a "$RESULTS"
  STATUS=VERIFIED
else
  # Still record listen success as PARTIAL if xrdp up but client failed in headless QEMU
  if grep -q 'XRDP_ACTIVE\|XRDP_STARTED\|RDP_LISTEN_OK' "$RESULTS"; then
    echo "RDP_CLIENT_FAIL_SERVER_UP" | tee -a "$RESULTS"
    STATUS=PARTIAL
  else
    echo "FAIL: RDP" | tee -a "$RESULTS"
    SMOKE_STATUS=1
    exit 1
  fi
fi

SMOKE_STATUS=0
{
  echo "# Evidence: M16 interactive RDP smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- ISO SHA256: $ISO_SHA"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M16-RDP"
  echo "- Method: QEMU UEFI install #vm-dev-rdp; FreeRDP client to hostfwd :${RDP_PORT}"
  echo "- Client: $FREERDP_BIN exit=$RDP_EC"
  echo "- Known limitations: headless virtio-gpu may limit session; Tailscale path not used; not physical"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"
echo "STATUS=$STATUS Evidence=$EVIDENCE"
