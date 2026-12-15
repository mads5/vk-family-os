#!/usr/bin/env bash
# M8 AI scaffolding smoke: structure + optional Docker eval.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-host}"
RESULTS="${RESULTS:-$ROOT/releases/qemu-smoke/m8-ai-results.txt}"
EVIDENCE="$ROOT/tests/evidence/M8-ai-smoke.md"

run_host() {
  test -f "$ROOT/specs/SPEC-M8-ai-local.md"
  test -f "$ROOT/docs/AI.md"
  test -f "$ROOT/docs/adr/ADR-007-local-ai-runtime.md"
  test -f "$ROOT/modules/profiles/ai.nix"
  test -f "$ROOT/machines/vm-ai/default.nix"
  test -f "$ROOT/machines/vm-ai-iso/default.nix"
  test -f "$ROOT/modules/capabilities/seed/ollama.json"
  grep -q 'vm-ai' "$ROOT/flake.nix"
  grep -q 'services.ollama' "$ROOT/modules/profiles/ai.nix"
  ! grep -q 'profiles/ai.nix' "$ROOT/modules/profiles/personal.nix"
  ! grep -q 'profiles/ai.nix' "$ROOT/modules/profiles/family.nix"
  ! grep -q 'sovereign.ai.enable' "$ROOT/machines/vm-dev/default.nix"
  echo HOST_STRUCTURE_OK
}

run_eval() {
  docker volume inspect sovereign-nix >/dev/null 2>&1 || docker volume create sovereign-nix >/dev/null
  docker run --rm -v "${ROOT}:/work" -v sovereign-nix:/nix -w /work nixos/nix sh -c '
    set -euo pipefail
    nix --extra-experimental-features "nix-command flakes" build .#vm-ai-toplevel \
      --option sandbox false -L --out-link /work/result-ai
    test -e /work/result-ai/sw/bin/ollama
    echo EVAL_OK
  '
}

TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT
set +e
{
  echo "=== M8 AI smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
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
  echo "# Evidence: M8 AI scaffolding smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Mode: $MODE"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M8-AI-SMOKE"
  echo "- Known limitations: eval only here; no model pull; runtime is TEST-M8-AI-RUNTIME"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
[[ "$rc" -eq 0 ]] || exit "$rc"
if [[ "$MODE" == eval ]]; then [[ "$STATUS" == VERIFIED ]]; else [[ "$STATUS" == VERIFIED || "$STATUS" == PARTIAL ]]; fi
