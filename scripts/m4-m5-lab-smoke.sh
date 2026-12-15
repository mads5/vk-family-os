#!/usr/bin/env bash
# M4/M5 scaffolding smoke: structure + optional Docker eval.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-host}"
RESULTS="${RESULTS:-$ROOT/releases/qemu-smoke/m4-m5-lab-results.txt}"
EVIDENCE="$ROOT/tests/evidence/M4-M5-lab-smoke.md"

run_host() {
  test -f "$ROOT/specs/SPEC-M4-open-source-lab.md"
  test -f "$ROOT/specs/SPEC-M5-kernel-lab.md"
  test -f "$ROOT/docs/LAB.md"
  test -f "$ROOT/docs/KERNEL_LAB.md"
  test -f "$ROOT/modules/profiles/lab.nix"
  test -f "$ROOT/modules/profiles/kernel-lab.nix"
  test -f "$ROOT/machines/vm-oslab/default.nix"
  test -f "$ROOT/machines/vm-klab/default.nix"
  grep -q 'vm-oslab' "$ROOT/flake.nix"
  grep -q 'vm-klab' "$ROOT/flake.nix"
  ! grep -q 'profiles/lab.nix' "$ROOT/modules/profiles/personal.nix"
  ! grep -q 'kernel-lab' "$ROOT/modules/profiles/personal.nix"
  ! grep -q 'boot.kernelPackages' "$ROOT/modules/profiles/kernel-lab.nix"
  echo HOST_STRUCTURE_OK
}

run_eval() {
  docker volume inspect sovereign-nix >/dev/null 2>&1 || docker volume create sovereign-nix >/dev/null
  docker run --rm -v "${ROOT}:/work" -v sovereign-nix:/nix -w /work nixos/nix sh -c '
    set -euo pipefail
    nix --extra-experimental-features "nix-command flakes" build .#vm-oslab-toplevel .#vm-klab-toplevel \
      --option sandbox false -L --out-link /work/result-oslab
    # second out-link
    nix --extra-experimental-features "nix-command flakes" build .#vm-klab-toplevel \
      --option sandbox false --out-link /work/result-klab
    test -e /work/result-oslab/sw/bin/git
    test -e /work/result-klab/sw/bin/gcc
    echo EVAL_OK
  '
}

TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT
set +e
{
  echo "=== M4/M5 lab smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
  echo "MODE=$MODE"
  case "$MODE" in
  host) run_host ;;
  eval) run_host; run_eval ;;
  *) echo "usage: $0 [host|eval]"; exit 2 ;;
  esac
} >"$TMP" 2>&1
rc=$?
set -e
tee "$RESULTS" <"$TMP"

STATUS=FAILED
grep -q EVAL_OK "$RESULTS" && STATUS=VERIFIED
grep -q HOST_STRUCTURE_OK "$RESULTS" && [[ "$STATUS" != VERIFIED ]] && STATUS=PARTIAL

{
  echo "# Evidence: M4/M5 lab scaffolding smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Mode: $MODE"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M4-M5-LAB-SMOKE"
  echo "- Known limitations: eval only; no full kernel compile; no untrusted package install"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
[[ "$rc" -eq 0 ]] || exit "$rc"
if [[ "$MODE" == eval ]]; then [[ "$STATUS" == VERIFIED ]]; else [[ "$STATUS" == VERIFIED || "$STATUS" == PARTIAL ]]; fi
