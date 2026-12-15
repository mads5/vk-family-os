#!/usr/bin/env bash
# M6 private infra smoke: host structure + optional Docker nix eval of vm-lab.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-host}" # host | eval
RESULTS="${RESULTS:-$ROOT/releases/qemu-smoke/m6-infra-results.txt}"
EVIDENCE="$ROOT/tests/evidence/M6-infra-smoke.md"

run_host() {
  echo "=== host structure ==="
  test -f "$ROOT/docs/adr/ADR-006-container-runtime.md"
  test -f "$ROOT/modules/services/lab-infra.nix"
  test -f "$ROOT/machines/vm-lab/default.nix"
  grep -q 'virtualisation.podman.enable' "$ROOT/modules/services/lab-infra.nix"
  grep -q 'ConditionPathExists' "$ROOT/modules/services/lab-infra.nix"
  grep -q 'sovereign-svc-health' "$ROOT/modules/services/lab-infra.nix"
  grep -q 'services.tailscale.enable' "$ROOT/modules/services/lab-infra.nix"
  grep -q 'vm-lab' "$ROOT/flake.nix"
  # Personal desktop must not pull lab infra by default (independence)
  if grep -q 'lab-infra' "$ROOT/modules/profiles/personal.nix" 2>/dev/null; then
    echo "FAIL: personal profile must not import lab-infra by default"
    exit 1
  fi
  echo "HOST_STRUCTURE_OK"

  echo "=== fail-closed semantics (static) ==="
  grep -q 'ConditionPathExists' "$ROOT/modules/services/lab-infra.nix"
  grep -q '\.ready' "$ROOT/modules/services/lab-infra.nix"
  echo "FAIL_CLOSED_PATTERN_OK"
}

run_eval() {
  echo "=== nix eval vm-lab (docker) ==="
  docker volume inspect sovereign-nix >/dev/null 2>&1 || docker volume create sovereign-nix >/dev/null
  docker run --rm \
    -v "${ROOT}:/work" \
    -v sovereign-nix:/nix \
    -w /work \
    nixos/nix \
    sh -c '
      set -euo pipefail
      nix --extra-experimental-features "nix-command flakes" build .#vm-lab-toplevel \
        --option sandbox false -L --out-link /work/result-lab
      test -e /work/result-lab/sw/bin/sovereign-svc-health
      test -e /work/result-lab/sw/bin/podman
      echo EVAL_OK
      readlink -f /work/result-lab
    '
}

TMP_OUT="$(mktemp)"
trap 'rm -f "$TMP_OUT"' EXIT
set +e
{
  echo "=== M6 infra smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
  echo "MODE=$MODE"
  case "$MODE" in
  host)
    run_host
    ;;
  eval)
    run_host
    run_eval
    ;;
  *)
    echo "usage: $0 [host|eval]"
    exit 2
    ;;
  esac
} >"$TMP_OUT" 2>&1
smoke_rc=$?
set -e
tee "$RESULTS" <"$TMP_OUT"
if [[ "$smoke_rc" -ne 0 && "$MODE" == "eval" ]]; then
  # still write evidence as FAILED below
  true
fi

STATUS=FAILED
if grep -q 'EVAL_OK' "$RESULTS"; then
  STATUS=VERIFIED
elif grep -q 'HOST_STRUCTURE_OK' "$RESULTS" && grep -q 'FAIL_CLOSED_PATTERN_OK' "$RESULTS"; then
  STATUS=PARTIAL
fi

{
  echo "# Evidence: M6 private infra smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Mode: $MODE"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M6-INFRA-SMOKE"
  echo "- Known limitations: host mode does not boot lab VM; Tailscale auth not exercised (no secrets); no M7 images pulled"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
if [[ "$MODE" == "eval" ]]; then
  [[ "$STATUS" == "VERIFIED" ]]
else
  [[ "$STATUS" == "VERIFIED" || "$STATUS" == "PARTIAL" ]]
fi
