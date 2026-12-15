#!/usr/bin/env bash
# M2 smoke: verify SovereignHome dirs + desktop entries on a running guest via SSH.
# Defaults to installed persist qcow path used by M1 (SSH :2223 as owner).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# Live ISO gui-smoke uses :2222 as nixos; installed disk uses :2223 as owner.
SSH_PORT="${SSH_PORT:-2222}"
KEY="${KEY:-$ROOT/releases/qemu-smoke/smoke_ed25519}"
USER="${SMOKE_USER:-nixos}"
RESULTS="${RESULTS:-$ROOT/releases/qemu-smoke/m2-workspace-results.txt}"
EVIDENCE="$ROOT/tests/evidence/M2-2026-12-15-workspace-smoke.md"

if [[ ! -f "$KEY" ]]; then
  echo "FAIL: missing SSH key $KEY (run persist smoke once or set KEY=)"
  exit 1
fi

ssh_as() {
  ssh -i "$KEY" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
    -o IdentitiesOnly=yes -o ConnectTimeout=5 -p "$SSH_PORT" \
    "${USER}@127.0.0.1" "$@"
}

{
  echo "=== M2 workspace smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
  ssh_as 'bash -s' <<'EOS'
set -euo pipefail
echo "=== identity ==="
hostname; id; echo "HOME=$HOME"
echo "=== directories ==="
for d in Daily Development Intelligence Explore Projects Lab Infrastructure; do
  if sudo test -d "/home/owner/SovereignHome/$d" 2>/dev/null || test -d "$HOME/SovereignHome/$d"; then
    echo "DIR_OK $d"
  else
    echo "DIR_MISSING $d"
  fi
done
echo "=== desktop files ==="
ls /run/current-system/sw/share/applications/sovereign-*.desktop 2>/dev/null | tee /tmp/sovereign-desktops.txt
test -s /tmp/sovereign-desktops.txt
grep -q 'Sovereign · Daily\|Sovereign Home' /run/current-system/sw/share/applications/sovereign-*.desktop
grep -q 'SovereignHome/Daily' /run/current-system/sw/share/applications/sovereign-workspace-daily.desktop
echo "DESKTOP_OK"
command -v plasmashell >/dev/null
command -v dolphin >/dev/null
echo "NATIVE_OK"
echo "=== places / favorites (if activated) ==="
if sudo test -f /home/owner/.local/share/user-places.xbel 2>/dev/null; then
  sudo grep -q 'SovereignHome/Daily' /home/owner/.local/share/user-places.xbel && echo PLACES_OK || echo PLACES_PARTIAL
else
  echo PLACES_PENDING
fi
if sudo test -f /home/owner/.config/kactivitymanagerd-statsrc 2>/dev/null; then
  sudo grep -q 'sovereign-home-root.desktop\|firefox.desktop' /home/owner/.config/kactivitymanagerd-statsrc && echo KICKOFF_SEED_OK || echo KICKOFF_SEED_PARTIAL
else
  echo KICKOFF_SEED_PENDING
fi
EOS
} | tee "$RESULTS"

STATUS=FAILED
if grep -q 'DIR_OK Daily' "$RESULTS" \
  && grep -q 'DIR_OK Lab' "$RESULTS" \
  && grep -q 'DESKTOP_OK' "$RESULTS" \
  && grep -q 'NATIVE_OK' "$RESULTS" \
  && ! grep -q 'DIR_MISSING' "$RESULTS"; then
  STATUS=PARTIAL
fi
if [[ "$STATUS" == "PARTIAL" ]] \
  && grep -q 'PLACES_OK' "$RESULTS" \
  && grep -q 'KICKOFF_SEED_OK' "$RESULTS"; then
  STATUS=VERIFIED
fi

{
  echo "# Evidence: M2 workspace layout smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Environment: SSH ${USER}@127.0.0.1:${SSH_PORT} (guest must already be running)"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M2-WORKSPACE-SMOKE"
  echo "- Known limitations: does not click Kickoff UI; verifies files/dirs only"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
[[ "$STATUS" == "VERIFIED" ]]
