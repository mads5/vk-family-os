#!/usr/bin/env bash
# M9 explore/dev scaffolding smoke: structure + optional Docker eval.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-host}"
RESULTS="${RESULTS:-$ROOT/releases/qemu-smoke/m9-explore-results.txt}"
EVIDENCE="$ROOT/tests/evidence/M9-explore-smoke.md"

run_host() {
  test -f "$ROOT/specs/SPEC-M9-explore-dev.md"
  test -f "$ROOT/docs/EXPLORE.md"
  test -f "$ROOT/modules/profiles/explore.nix"
  test -f "$ROOT/modules/profiles/developer.nix"
  test -f "$ROOT/modules/profiles/astronomy.nix"
  test -f "$ROOT/modules/profiles/science.nix"
  test -f "$ROOT/modules/profiles/pkm.nix"
  test -f "$ROOT/modules/profiles/learning.nix"
  test -f "$ROOT/modules/capabilities/seed/stellarium.json"
  test -f "$ROOT/modules/capabilities/seed/ghostwriter.json"
  test -f "$ROOT/modules/capabilities/seed/anki.json"
  grep -q 'explore.nix' "$ROOT/modules/profiles/personal.nix"
  ! grep -q 'explore.nix' "$ROOT/modules/profiles/family.nix"
  ! grep -q 'profiles/developer' "$ROOT/modules/profiles/family.nix"
  ! grep -q 'profiles/astronomy' "$ROOT/modules/profiles/family.nix"
  grep -q 'REQ-DEV' "$ROOT/docs/REQUIREMENTS.md"
  grep -q 'REQ-SPACE' "$ROOT/docs/REQUIREMENTS.md"
  echo HOST_STRUCTURE_OK
}

run_eval() {
  docker volume inspect sovereign-nix >/dev/null 2>&1 || docker volume create sovereign-nix >/dev/null
  docker run --rm -v "${ROOT}:/work" -v sovereign-nix:/nix -w /work nixos/nix sh -c '
    set -euo pipefail
    nix --extra-experimental-features "nix-command flakes" build .#vm-dev-toplevel \
      --option sandbox false -L --out-link /work/result-m9-dev
    test -e /work/result-m9-dev/sw/bin/nvim
    test -e /work/result-m9-dev/sw/bin/rg
    test -e /work/result-m9-dev/sw/bin/stellarium
    test -e /work/result-m9-dev/sw/bin/gnuplot
    test -e /work/result-m9-dev/sw/bin/units
    test -e /work/result-m9-dev/sw/bin/ghostwriter
    test -e /work/result-m9-dev/sw/bin/anki
    test -e /work/result-m9-dev/etc/sovereign-home/capabilities/stellarium.json
    # Family must not pull explore bundle via personal/explore
    nix --extra-experimental-features "nix-command flakes" build .#vm-family-toplevel \
      --option sandbox false -L --out-link /work/result-m9-family
    if test -e /work/result-m9-family/sw/bin/stellarium; then
      echo "FAIL: family has stellarium" >&2
      exit 1
    fi
    echo EVAL_OK
  '
}

TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT
set +e
{
  echo "=== M9 explore smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "REV=$(git -C "$ROOT" rev-parse --short HEAD)"
  echo "MODE=$MODE"
  case "$MODE" in
  host) run_host ;;
  eval)
    run_host
    run_eval
    ;;
  *)
    echo "usage: $0 [host|eval]"
    exit 2
    ;;
  esac
} >"$TMP" 2>&1
rc=$?
set -e
tee "$RESULTS" <"$TMP"

STATUS=FAILED
grep -q EVAL_OK "$RESULTS" && STATUS=VERIFIED
grep -q HOST_STRUCTURE_OK "$RESULTS" && [[ "$STATUS" != VERIFIED ]] && STATUS=PARTIAL

{
  echo "# Evidence: M9 explore/dev scaffolding smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M9-EXPLORE-SMOKE"
  echo "- Method: host structure checks + optional Docker \`nix build .#vm-dev-toplevel\` / family negative"
  echo "- Environment: macOS host; eval uses \`nixos/nix\` container + sovereign-nix volume"
  echo "- Known limitations: no live ISO GUI smoke; family negative is path presence only"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
exit "$rc"
