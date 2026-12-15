#!/usr/bin/env bash
# M3 capability registry smoke on a running guest (SSH) or local if sovereign-cap exists.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-ssh}" # ssh | local | validate
RESULTS="${RESULTS:-$ROOT/releases/qemu-smoke/m3-capability-results.txt}"
EVIDENCE="$ROOT/tests/evidence/M3-capability-smoke.md"
SSH_PORT="${SSH_PORT:-2222}"
KEY="${KEY:-$ROOT/releases/qemu-smoke/smoke_ed25519}"
USER="${SMOKE_USER:-nixos}"

run_validate() {
  python3 "$ROOT/tests/capabilities/test_sovereign_cap_validate.py" -v
}

remote() {
  ssh -i "$KEY" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
    -o IdentitiesOnly=yes -o ConnectTimeout=5 -p "$SSH_PORT" \
    "${USER}@127.0.0.1" "$@"
}

run_ssh() {
  remote 'bash -s' <<'EOS'
set -euo pipefail
command -v sovereign-cap
sovereign-cap list | tee /tmp/cap-list.txt
test "$(grep -c $'\t' /tmp/cap-list.txt || true)" -ge 4 || test "$(wc -l < /tmp/cap-list.txt)" -ge 4
sovereign-cap status firefox | tee /tmp/cap-ff.txt
grep -q $'firefox\tavailable\t' /tmp/cap-ff.txt
sovereign-cap launch firefox --dry-run | tee /tmp/cap-launch.txt
grep -q 'DRY_RUN' /tmp/cap-launch.txt
# negative: reject shell manifest
cat >/tmp/evil.json <<'JSON'
{
  "id": "evil",
  "name": "Evil",
  "provider": "test",
  "integrationLevel": 0,
  "launch": { "kind": "exec", "argv": ["/run/current-system/sw/bin/bash", "-c", "id"] },
  "availability": { "kind": "exec", "argv": ["/run/current-system/sw/bin/true"] },
  "dataOwner": "user",
  "lifecycle": "user"
}
JSON
if sovereign-cap register /tmp/evil.json 2>/tmp/evil.err; then
  echo NEGATIVE_FAIL
  exit 1
fi
grep -qi 'error\|shell\|not allowed\|forbidden\|must' /tmp/evil.err
echo NEGATIVE_OK
echo M3_SMOKE_OK
EOS
}

{
  echo "=== M3 capability smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
  echo "MODE=$MODE"
  case "$MODE" in
  validate)
    run_validate
    echo VALIDATE_OK
    ;;
  local)
    command -v sovereign-cap
    sovereign-cap list
    sovereign-cap status firefox || true
    sovereign-cap launch firefox --dry-run || true
    echo LOCAL_PARTIAL
    ;;
  ssh)
    run_validate
    echo VALIDATE_OK
    run_ssh
    ;;
  *)
    echo "usage: $0 [ssh|local|validate]"
    exit 2
    ;;
  esac
} | tee "$RESULTS"

STATUS=FAILED
if grep -q 'VALIDATE_OK' "$RESULTS" && grep -q 'M3_SMOKE_OK' "$RESULTS"; then
  STATUS=VERIFIED
elif grep -q 'VALIDATE_OK' "$RESULTS"; then
  STATUS=PARTIAL
fi

{
  echo "# Evidence: M3 capability registry smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Mode: $MODE"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M3-CAPABILITY-SMOKE"
  echo "- Known limitations: launch dry-run only in automated smoke; full gtk-launch needs graphical session"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
if [[ "$MODE" == "ssh" ]]; then
  [[ "$STATUS" == "VERIFIED" ]]
else
  [[ "$STATUS" == "VERIFIED" || "$STATUS" == "PARTIAL" ]]
fi
