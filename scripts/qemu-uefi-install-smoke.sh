#!/usr/bin/env bash
# M11A: UEFI clean-disk install via sovereign-install (or flake path), then boot without media.
# Default: aarch64 HVF (practical on Apple Silicon). Set ARCH=x86_64 for TCG UEFI (slow).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck source=lib/lab-pass.sh
source "$ROOT/scripts/lib/lab-pass.sh"
lab_pass_load
ARCH="${ARCH:-aarch64}"
FW="${FW:-/opt/homebrew/share/qemu}"
WORKDIR="${WORKDIR:-$ROOT/releases/qemu-smoke}"
SSH_PORT="${SSH_PORT:-2231}"
MEM="${MEM:-8192}"
STAGE="$WORKDIR/flake-stage-m11a"
KEY="$WORKDIR/smoke_ed25519"
RESULTS="$WORKDIR/m11a-uefi-install-results.txt"
MARKER_CONTENT="sovereign-home-m11a-uefi-$(date -u +%Y%m%dT%H%M%SZ)"
KEEP_QEMU="${KEEP_QEMU:-0}"
ISO_SHA=""
MON="$WORKDIR/m11a-uefi-${ARCH}.monitor.sock"

mkdir -p "$WORKDIR"

case "$ARCH" in
aarch64)
  ISO="${ISO:-$ROOT/releases/sovereign-home-m1-aarch64.iso}"
  DISK="${DISK:-$WORKDIR/m11a-uefi-aarch64.qcow2}"
  LOG="$WORKDIR/m11a-uefi-aarch64.log"
  SOCK="$WORKDIR/m11a-uefi-aarch64.sock"
  PIDFILE="$WORKDIR/m11a-uefi-aarch64.pid"
  FLAKE_ATTR="vm-dev"
  QEMU_BIN=/opt/homebrew/bin/qemu-system-aarch64
  EVIDENCE="$ROOT/tests/evidence/M11A-uefi-install-smoke.md"
  ;;
x86_64)
  ISO="${ISO:-$ROOT/releases/sovereign-home-m1-x86_64.iso}"
  DISK="${DISK:-$WORKDIR/m11a-uefi-x86_64.qcow2}"
  LOG="$WORKDIR/m11a-uefi-x86_64.log"
  SOCK="$WORKDIR/m11a-uefi-x86_64.sock"
  PIDFILE="$WORKDIR/m11a-uefi-x86_64.pid"
  FLAKE_ATTR="vm-dev-x86_64"
  QEMU_BIN=/opt/homebrew/bin/qemu-system-x86_64
  EVIDENCE="$ROOT/tests/evidence/M11A-uefi-x86-install-smoke.md"
  ;;
*)
  echo "ARCH must be aarch64 or x86_64" >&2
  exit 2
  ;;
esac

if [[ ! -f "$ISO" ]]; then
  echo "Missing ISO: $ISO — rebuild with flake-bundle first" >&2
  exit 1
fi

[[ -f "$KEY" ]] || ssh-keygen -t ed25519 -N '' -f "$KEY" -C 'sovereign-m11a' >/dev/null
PUB="$(cat "${KEY}.pub")"

rm -rf "$STAGE"
mkdir -p "$STAGE"
cp -a "$ROOT/flake.nix" "$ROOT/flake.lock" "$STAGE/"
cp -a "$ROOT/modules" "$ROOT/machines" "$ROOT/users" "$STAGE/"

# Installed images disable PasswordAuthentication — bake smoke pubkey into staged flake.
cat >"$STAGE/modules/smoke-ssh-key.nix" <<EOF
{ ... }: {
  users.users.owner.openssh.authorizedKeys.keys = [ "$PUB" ];
}
EOF
for mach in "$STAGE"/machines/vm-dev "$STAGE"/machines/vm-dev-x86_64 "$STAGE"/machines/vm-server; do
  if [[ -f "$mach/default.nix" ]] && ! grep -q smoke-ssh-key.nix "$mach/default.nix"; then
    # Insert import after opening imports = [ 
    perl -i -0pe 's/(imports\s*=\s*\[)/$1\n    ..\/..\/modules\/smoke-ssh-key.nix/' "$mach/default.nix" || true
  fi
done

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
  if [[ "$KEEP_QEMU" == "1" && -f "$PIDFILE" ]] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "KEEP_QEMU=1 — left running :${SSH_PORT}"
  else
    cleanup_qemu || true
  fi
  if [[ "$SMOKE_STATUS" -ne 0 ]]; then
    exit "$SMOKE_STATUS"
  fi
  exit "$ec"
}
trap on_exit EXIT

serial_send() {
  # Never fail the smoke if the console socket flaps (x86 TCG GRUB especially).
  # -T2 avoids hanging when the guest ignores serial (common on x86 VGA).
  if [[ ! -S "$SOCK" ]]; then
    return 0
  fi
  printf '%s' "$1" | socat -T2 - "UNIX-CONNECT:$SOCK" >/dev/null 2>&1 || true
}

monitor_sendkey() {
  # QEMU monitor sendkey — works when GRUB ignores serial input.
  # -T1: drop after 1s idle; bare socat hangs forever on the open monitor socket.
  local key="$1"
  if [[ ! -S "$MON" ]]; then
    return 0
  fi
  printf 'sendkey %s\n' "$key" | socat -T1 - "UNIX-CONNECT:$MON" >/dev/null 2>&1 || true
}

ssh_banner_ready() {
  # nc -z alone is a false positive (connect before sshd ready / stale listeners).
  local banner
  banner="$( (printf '' | nc -w 2 127.0.0.1 "$SSH_PORT" 2>/dev/null || true) | tr -d '\r' | head -c 200 )"
  [[ "$banner" == *OpenSSH* ]]
}

start_qemu() {
  local mode="$1" # live|disk
  cleanup_qemu || true
  rm -f "$SOCK"
  sleep 1
  local -a cmd=()
  local -a boot=()
  if [[ "$mode" == "live" ]]; then
    boot=(-cdrom "$ISO" -boot order=d)
  else
    boot=(-boot order=c)
  fi

  if [[ "$ARCH" == "aarch64" ]]; then
    # Preserve EFI vars across live→disk so boot entries survive (refresh only for live).
    if [[ "$mode" == "live" || ! -f "$WORKDIR/vars-m11a-aarch64.fd" ]]; then
      cp "$FW/edk2-arm-vars.fd" "$WORKDIR/vars-m11a-aarch64.fd"
    fi
    cmd=(
      "$QEMU_BIN" -name sovereign-m11a-uefi
      -machine virt,accel=hvf,highmem=on -cpu host -m "$MEM" -smp 4
      -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-aarch64-code.fd"
      -drive if=pflash,format=raw,file="$WORKDIR/vars-m11a-aarch64.fd"
      -drive if=none,id=vd0,file="$DISK",format=qcow2
      -device virtio-blk-pci,drive=vd0
      -device virtio-net-pci,netdev=n0
      -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22
      -virtfs local,path="$STAGE",mount_tag=hostrepo,security_model=none,id=hostrepo,readonly=on
      -device virtio-gpu-pci -display none
      -chardev socket,id=cons,path="$SOCK",server=on,wait=off,logfile="$LOG",logappend=on
      -serial chardev:cons -monitor none
      "${boot[@]}"
    )
  else
    if [[ "$mode" == "live" || ! -f "$WORKDIR/vars-m11a-x86.fd" ]]; then
      cp "$FW/edk2-i386-vars.fd" "$WORKDIR/vars-m11a-x86.fd"
    fi
    rm -f "$MON"
    cmd=(
      "$QEMU_BIN" -name sovereign-m11a-uefi-x86
      -machine q35,accel=tcg -cpu max -m "$MEM" -smp 4
      -drive if=pflash,format=raw,readonly=on,file="$FW/edk2-x86_64-code.fd"
      -drive if=pflash,format=raw,file="$WORKDIR/vars-m11a-x86.fd"
      -drive if=none,id=vd0,file="$DISK",format=qcow2
      -device virtio-blk-pci,drive=vd0
      -device virtio-net-pci,netdev=n0
      -netdev user,id=n0,hostfwd=tcp:127.0.0.1:${SSH_PORT}-:22
      -virtfs local,path="$STAGE",mount_tag=hostrepo,security_model=none,id=hostrepo,readonly=on
      -vga std -display none
      -chardev socket,id=cons,path="$SOCK",server=on,wait=off,logfile="$LOG",logappend=on
      -serial chardev:cons
      -monitor unix:"$MON",server=on,wait=off
      "${boot[@]}"
    )
  fi

  nohup "${cmd[@]}" </dev/null >"$WORKDIR/m11a-uefi-qemu.err" 2>&1 &
  echo $! >"$PIDFILE"
  sleep 3
  if ! kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "FAIL: QEMU did not start" | tee -a "$RESULTS"
    cat "$WORKDIR/m11a-uefi-qemu.err" || true
    SMOKE_STATUS=1
    exit 1
  fi
}

wait_live_shell() {
  echo "Waiting for live shell (ARCH=$ARCH)..."
  local i
  local sent_text_menu=0
  local sent_boot_enter=0
  for i in $(seq 1 600); do
    if grep -a -qE 'nixos@sovereign-live|sovereign-live login:' "$LOG" 2>/dev/null; then
      sleep 8
      return 0
    fi
    # x86 UEFI ISO: graphical GRUB ignores serial — use monitor sendkey BEFORE trusting SSH.
    if [[ "$ARCH" == "x86_64" ]]; then
      if [[ "$sent_text_menu" -eq 0 ]] && grep -a -q "Press 't' to use the text boot menu" "$LOG" 2>/dev/null; then
        echo "sendkey t (text boot menu)..." | tee -a "$RESULTS"
        monitor_sendkey t
        serial_send 't'
        sent_text_menu=1
        sleep 3
      fi
      if [[ "$sent_text_menu" -eq 1 && "$sent_boot_enter" -eq 0 ]] && grep -a -qiE 'NixOS.*Installer|Installer' "$LOG" 2>/dev/null; then
        echo "sendkey ret (boot Installer)..." | tee -a "$RESULTS"
        monitor_sendkey ret
        serial_send $'\n'
        sent_boot_enter=1
        sleep 3
      fi
      if [[ "$sent_text_menu" -eq 1 && $((i % 20)) -eq 0 ]]; then
        monitor_sendkey ret
      fi
      # Do not treat SSH as live until we have attempted GRUB boot (avoids stale port).
      if [[ "$sent_boot_enter" -eq 0 ]]; then
        sleep 3
        continue
      fi
    fi
    # OpenSSH banner required (serial may stay quiet on x86 VGA).
    if ssh_banner_ready; then
      sleep 5
      return 0
    fi
    if (( i % 20 == 0 )); then
      echo "wait_live i=$i logbytes=$(wc -c <"$LOG" 2>/dev/null || echo 0)" | tee -a "$RESULTS"
    fi
    sleep 3
  done
  echo "FAIL: live shell/SSH not seen" | tee -a "$RESULTS"
  tail -c 3000 "$LOG" | strings | tail -40 || true
  return 1
}

wait_disk_shell() {
  echo "Waiting for installed system..."
  local i
  for i in $(seq 1 400); do
    if grep -a -qE 'owner@sovereign-vm|sovereign-vm login:' "$LOG" 2>/dev/null; then
      sleep 8
      return 0
    fi
    if ssh_banner_ready; then
      sleep 5
      return 0
    fi
    sleep 3
  done
  return 1
}

ssh_as() {
  local user="$1"
  shift
  ssh -i "$KEY" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
    -o IdentitiesOnly=yes -o ConnectTimeout=8 -p "$SSH_PORT" \
    "${user}@127.0.0.1" "$@"
}

wait_ssh_key() {
  local user="$1"
  local i
  for i in $(seq 1 90); do
    if ssh_as "$user" 'echo SSH_OK' 2>/dev/null | grep -q SSH_OK; then
      return 0
    fi
    sleep 3
  done
  return 1
}

inject_ssh_live() {
  # Live ISO ships users/owner; serial is often silent on x86 VGA — prefer expect inject.
  if command -v expect >/dev/null; then
    export PUB SSH_PORT LAB_PASS
    expect <<'EOF' || true
set timeout 45
spawn ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
  -o PreferredAuthentications=password -o PubkeyAuthentication=no \
  -o NumberOfPasswordPrompts=1 -o ConnectTimeout=10 \
  -p $env(SSH_PORT) owner@127.0.0.1 \
  "mkdir -p ~/.ssh && chmod 700 ~/.ssh && printf '%s\\n' \"$env(PUB)\" > ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys && echo PW_INJECT_OK"
expect {
  -re "(?i)password:" { send "$env(LAB_PASS)\r" }
  -re "PW_INJECT_OK" {}
  eof {}
  timeout {}
}
expect {
  -re "PW_INJECT_OK" {}
  eof {}
  timeout {}
}
EOF
  fi
  # Serial fallback (works when console=ttyS0 / aarch64 virt console)
  serial_send $'\n' 2>/dev/null || true
  sleep 1
  serial_send 'mkdir -p ~/.ssh && chmod 700 ~/.ssh'$'\n'
  sleep 1
  serial_send "printf '%s\\n' '${PUB}' > ~/.ssh/authorized_keys"$'\n'
  sleep 1
  serial_send 'chmod 600 ~/.ssh/authorized_keys'$'\n'
  sleep 1
  serial_send 'sudo systemctl restart sshd || sudo systemctl start sshd; echo SSH_INJECT_DONE'$'\n'
  sleep 6
}

ISO_SHA="$(shasum -a 256 "$ISO" | awk '{print $1}')"
{
  echo "=== M11A UEFI install smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "ARCH=$ARCH"
  echo "ISO=$(basename "$ISO")"
  echo "SHA256=$ISO_SHA"
  echo "FLAKE_ATTR=$FLAKE_ATTR"
  echo "DISK=$DISK"
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
  echo "MARKER=$MARKER_CONTENT"
} | tee "$RESULTS"

echo "=== Phase 1: live UEFI + install ===" | tee -a "$RESULTS"
start_qemu live
wait_live_shell
inject_ssh_live
# Personal ISO ships owner (lab password); stock NixOS live may still have nixos.
LIVE_USER=""
if wait_ssh_key owner; then
  LIVE_USER=owner
elif wait_ssh_key nixos; then
  LIVE_USER=nixos
else
  echo "FAIL: cannot SSH to live" | tee -a "$RESULTS"
  SMOKE_STATUS=1
  exit 1
fi
echo "LIVE_USER=$LIVE_USER" | tee -a "$RESULTS"

# owner has wheelNeedsPassword=true — use sudo -S with lab password from host env.
ssh_as "$LIVE_USER" "LAB_PASS=$(printf '%q' "$LAB_PASS") bash -s" <<EOS | tee -a "$RESULTS"
set -euo pipefail
SUDO() {
  if [[ "\$(whoami)" == "owner" ]]; then
    printf '%s\n' "\$LAB_PASS" | sudo -S -E "\$@"
  else
    sudo -E "\$@"
  fi
}
echo "uname=\$(uname -m)"
SUDO mkdir -p /mnt-host
if ! mountpoint -q /mnt-host; then
  SUDO mount -t 9p -o trans=virtio,version=9p2000.L hostrepo /mnt-host
fi
test -f /mnt-host/flake.nix
test -f /mnt-host/machines/${FLAKE_ATTR}/default.nix || test -f /mnt-host/machines/vm-dev-x86_64/default.nix || test -f /mnt-host/machines/vm-dev/default.nix

# Prefer bundled sovereign-install when present (rebuilt ISO); else nixos-install from 9p.
SUDO wipefs -a /dev/vda || true
SUDO parted --script /dev/vda -- mklabel gpt
SUDO parted --script /dev/vda -- mkpart ESP fat32 1MiB 512MiB
SUDO parted --script /dev/vda -- set 1 esp on
SUDO parted --script /dev/vda -- mkpart primary ext4 512MiB 100%
SUDO mkfs.fat -F32 -n ESP /dev/vda1
SUDO mkfs.ext4 -F -L nixos /dev/vda2
SUDO mkdir -p /mnt
SUDO mount /dev/disk/by-label/nixos /mnt
SUDO mkdir -p /mnt/boot
SUDO mount /dev/disk/by-label/ESP /mnt/boot

if command -v sovereign-install >/dev/null; then
  echo "USING_SOVEREIGN_INSTALL=1"
  export SOVEREIGN_FLAKE_ATTR=${FLAKE_ATTR}
  # Helper expects flake at /etc/sovereign-home/flake — if missing, point via bind
  if [[ ! -f /etc/sovereign-home/flake/flake.nix ]]; then
    SUDO mkdir -p /etc/sovereign-home
    SUDO ln -sfn /mnt-host /etc/sovereign-home/flake
  fi
  SUDO -E env SOVEREIGN_FLAKE_ATTR=${FLAKE_ATTR} sovereign-install /mnt
else
  echo "USING_SOVEREIGN_INSTALL=0"
  echo "NOTE: live ISO lacks flake-bundle; installing via 9p flake (rebuild ISO to ship helper)"
  SUDO nixos-install --flake "/mnt-host#${FLAKE_ATTR}" --root /mnt --no-channel-copy --no-root-passwd -v
fi

SUDO mkdir -p /mnt/home/owner/.ssh
SUDO chmod 700 /mnt/home/owner/.ssh
sync
echo INSTALL_OK
EOS

# inject pubkey into installed root (do not pipe key into sudo -S stdin)
ssh_as "$LIVE_USER" "PUB=$(printf '%q' "$PUB") LAB_PASS=$(printf '%q' "$LAB_PASS") bash -s" <<'EOS'
set -euo pipefail
write_key() {
  mkdir -p /mnt/home/owner/.ssh
  chmod 700 /mnt/home/owner/.ssh
  printf '%s\n' "$PUB" > /mnt/home/owner/.ssh/authorized_keys
  chmod 600 /mnt/home/owner/.ssh/authorized_keys
  chown -R 1000:100 /mnt/home/owner 2>/dev/null || chown -R 1000:1000 /mnt/home/owner
  grep -q ssh-ed25519 /mnt/home/owner/.ssh/authorized_keys
  echo KEY_PLANTED
}
if [[ "$(whoami)" == "owner" ]]; then
  printf '%s\n' "$LAB_PASS" | sudo -S -E bash -c "$(declare -f write_key); write_key"
else
  write_key
fi
EOS

if ! grep -q INSTALL_OK "$RESULTS"; then
  echo "FAIL: install" | tee -a "$RESULTS"
  SMOKE_STATUS=1
  exit 1
fi

ssh_as "$LIVE_USER" "LAB_PASS=$(printf '%q' "$LAB_PASS") bash -s" <<'EOS' 2>/dev/null || true
if [[ "$(whoami)" == "owner" ]]; then
  printf '%s\n' "$LAB_PASS" | sudo -S poweroff
else
  sudo poweroff
fi
EOS
sleep 5
cleanup_qemu || true
sleep 2

echo "=== Phase 2: boot installed disk (no ISO) ===" | tee -a "$RESULTS"
echo "=== disk boot $(date -u +%Y-%m-%dT%H:%M:%SZ) ===" >>"$LOG"
start_qemu disk
wait_disk_shell || true
inject_ssh_live || true
if ! wait_ssh_key owner; then
  if command -v expect >/dev/null; then
    export PUB SSH_PORT LAB_PASS
    expect <<'EOF'
set timeout 60
spawn ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
  -o PreferredAuthentications=password -o PubkeyAuthentication=no \
  -o ConnectTimeout=15 -p $env(SSH_PORT) owner@127.0.0.1 \
  "mkdir -p ~/.ssh && chmod 700 ~/.ssh && printf '%s\\n' \"$env(PUB)\" > ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys && echo PW_INJECT_OK"
expect {
  -re "(?i)password:" { send "$env(LAB_PASS)\r" }
  eof {}
}
expect eof
EOF
  fi
  wait_ssh_key owner
fi

ssh_as owner "bash -s" <<EOS | tee -a "$RESULTS"
set -euo pipefail
echo "hostname=\$(hostname)"
uname -m
test -f /etc/NIXOS
grep -q personal /etc/sovereign-home/capabilities/firefox.json 2>/dev/null || test -d /home/owner/SovereignHome
echo "$MARKER_CONTENT" > /home/owner/SovereignHome/Daily/m11a-marker.txt || mkdir -p /home/owner/SovereignHome/Daily && echo "$MARKER_CONTENT" > /home/owner/SovereignHome/Daily/m11a-marker.txt
cat /home/owner/SovereignHome/Daily/m11a-marker.txt
echo M11A_DISK_OK
EOS

if ! grep -q M11A_DISK_OK "$RESULTS"; then
  echo "FAIL: installed identity" | tee -a "$RESULTS"
  SMOKE_STATUS=1
  exit 1
fi

# reboot persistence of marker
ssh_as owner 'sudo reboot' 2>/dev/null || true
sleep 8
cleanup_qemu || true
sleep 2
start_qemu disk
wait_disk_shell || true
wait_ssh_key owner
ssh_as owner "grep -q '$MARKER_CONTENT' /home/owner/SovereignHome/Daily/m11a-marker.txt && echo MARKER_OK" | tee -a "$RESULTS"

if ! grep -q MARKER_OK "$RESULTS"; then
  echo "FAIL: marker after reboot" | tee -a "$RESULTS"
  SMOKE_STATUS=1
  exit 1
fi

STATUS=VERIFIED
SMOKE_STATUS=0
{
  echo "# Evidence: M11A UEFI install + persistence"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- ISO SHA256: ${ISO_SHA}"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M11A-UEFI-INSTALL"
  if grep -q 'USING_SOVEREIGN_INSTALL=1' "$RESULTS"; then
    echo "- Method: QEMU UEFI, clean qcow2, sovereign-install (#${FLAKE_ATTR}), reboot without ISO, marker persist"
  else
    echo "- Method: QEMU UEFI, clean qcow2, nixos-install 9p flake (#${FLAKE_ATTR}), reboot without ISO, marker persist"
  fi
  echo "- Environment: ARCH=${ARCH}, MEM=${MEM}, SSH :${SSH_PORT}"
  echo "- Known limitations: Calamares GUI not exercised; physical HW not tested; x86 TCG if ARCH=x86_64 is slow"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
