#!/usr/bin/env bash
# M2 smoke: verify SovereignHome dirs + desktop entries on a running guest via SSH.
# Defaults to installed persist qcow path used by M1 (SSH :2223 as owner).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SSH_PORT="${SSH_PORT:-2223}"
KEY="${KEY:-$ROOT/releases/qemu-smoke/smoke_ed25519}"
USER="${USER:-owner}"
RESULTS="${RESULTS:-$ROOT/releases/qemu-smoke/m2-workspace-results.txt}"
EVIDENCE="$ROOT/tests/evidence/M2-workspace-smoke.md"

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
  test -d "$HOME/SovereignHome/$d" && echo "DIR_OK $d" || echo "DIR_MISSING $d"
done
echo "=== desktop files ==="
ls /run/current-system/sw/share/applications/sovereign-*.desktop 2>/dev/null | tee /tmp/sovereign-desktops.txt
test -s /tmp/sovereign-desktops.txt
grep -q 'Sovereign · Daily\|Sovereign Home' /run/current-system/sw/share/applications/sovereign-*.desktop
# Exec lines point at Dolphin + workspace path
grep -q 'SovereignHome/Daily' /run/current-system/sw/share/applications/sovereign-workspace-daily.desktop
echo "DESKTOP_OK"
# Native DE still present
command -v plasmashell >/dev/null
command -v dolphin >/dev/null
echo "NATIVE_OK"
EOS
} | tee "$RESULTS"

STATUS=FAILED
if grep -q 'DIR_OK Daily' "$RESULTS" \
  && grep -q 'DIR_OK Lab' "$RESULTS" \
  && grep -q 'DESKTOP_OK' "$RESULTS" \
  && grep -q 'NATIVE_OK' "$RESULTS" \
  && ! grep -q 'DIR_MISSING' "$RESULTS"; then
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
