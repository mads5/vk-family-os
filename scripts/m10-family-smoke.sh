#!/usr/bin/env bash
# M10 family-ready scaffolding smoke: structure + optional Docker eval.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-host}"
RESULTS="${RESULTS:-$ROOT/releases/qemu-smoke/m10-family-results.txt}"
EVIDENCE="$ROOT/tests/evidence/M10-family-smoke.md"

run_host() {
  test -f "$ROOT/specs/SPEC-M10-family-ready.md"
  test -f "$ROOT/docs/FAMILY.md"
  test -f "$ROOT/modules/experience/family-help.nix"
  test -f "$ROOT/modules/profiles/family.nix"
  grep -q 'family-help.nix' "$ROOT/modules/profiles/family.nix"
  grep -q 'milestone=M10' "$ROOT/modules/profiles/family.nix"
  grep -q 'system.autoUpgrade.enable' "$ROOT/modules/profiles/family.nix"
  grep -q 'configurationLimit' "$ROOT/modules/profiles/family.nix"
  grep -q 'Family machine (M10)' "$ROOT/docs/RECOVERY.md"
  grep -q 'REQ-OWNER-AWAY' "$ROOT/docs/REQUIREMENTS.md"
  ! grep -q 'explore.nix' "$ROOT/modules/profiles/family.nix"
  ! grep -q 'profiles/ai.nix' "$ROOT/modules/profiles/family.nix"
  ! grep -q 'family-cloud' "$ROOT/modules/profiles/family.nix"
  ! grep -q 'org.kde.konsole.desktop' "$ROOT/modules/experience/family-workspaces.nix"
  grep -q 'sovereign-family-guide.desktop' "$ROOT/modules/experience/family-workspaces.nix"
  echo HOST_STRUCTURE_OK
}

run_eval() {
  docker volume inspect sovereign-nix >/dev/null 2>&1 || docker volume create sovereign-nix >/dev/null
  docker run --rm -v "${ROOT}:/work" -v sovereign-nix:/nix -w /work nixos/nix sh -c '
    set -euo pipefail
    nix --extra-experimental-features "nix-command flakes" build .#vm-family-toplevel \
      --option sandbox false -L --out-link /work/result-m10-family
    test -e /work/result-m10-family/sw/bin/firefox
    test -e /work/result-m10-family/sw/bin/gwenview
    test -e /work/result-m10-family/sw/bin/elisa
    test -e /work/result-m10-family/sw/bin/okular
    test -e /work/result-m10-family/sw/bin/kate
    test -f /work/result-m10-family/etc/sovereign-home/FAMILY-HELP.txt
    test -f /work/result-m10-family/etc/sovereign-home/profile-family
    grep -q milestone=M10 /work/result-m10-family/etc/sovereign-home/profile-family
    if test -e /work/result-m10-family/sw/bin/stellarium; then
      echo "FAIL: family has stellarium" >&2
      exit 1
    fi
    if test -e /work/result-m10-family/sw/bin/ollama; then
      echo "FAIL: family has ollama" >&2
      exit 1
    fi
    if test -e /work/result-m10-family/etc/systemd/system/podman-nextcloud.service; then
      echo "FAIL: family has nextcloud unit" >&2
      exit 1
    fi
    echo EVAL_OK
  '
}

TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT
set +e
{
  echo "=== M10 family smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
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
  echo "# Evidence: M10 family-ready scaffolding smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M10-FAMILY-SMOKE"
  echo "- Method: host structure + optional Docker \`nix build .#vm-family-toplevel\` (viewers, help, negatives)"
  echo "- Environment: macOS host; eval uses \`nixos/nix\` container + sovereign-nix volume"
  echo "- Known limitations: no live 30-day soak; no real family data restore; GUI Kickoff not clicked"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
exit "$rc"
