#!/usr/bin/env bash
# M11A host/eval scaffolding smoke (not full UEFI install — that is qemu-uefi-install-smoke).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-host}"
RESULTS="${RESULTS:-$ROOT/releases/qemu-smoke/m11a-install-results.txt}"
EVIDENCE="$ROOT/tests/evidence/M11A-install-smoke.md"

run_host() {
  test -f "$ROOT/docs/DEPLOYMENT_GAP_AUDIT.md"
  test -f "$ROOT/specs/SPEC-M11A-installable-os.md"
  test -f "$ROOT/modules/installer/flake-bundle.nix"
  test -f "$ROOT/machines/vm-dev-x86_64/default.nix"
  grep -q 'flake-bundle.nix' "$ROOT/machines/vm-dev-iso/default.nix"
  grep -q 'flake-bundle.nix' "$ROOT/machines/vm-dev-iso-x86_64/default.nix"
  grep -q 'vm-dev-x86_64' "$ROOT/flake.nix"
  grep -q 'sovereign-install' "$ROOT/modules/installer/flake-bundle.nix"
  # Persist evidence must remain labeled as non-Calamares
  grep -q 'no Calamares' "$ROOT/scripts/qemu-install-persist-smoke.sh"
  echo HOST_STRUCTURE_OK
}

run_eval() {
  # Separate store volume: mixing aarch64 + amd64 in one /nix confuses platform builds.
  docker volume inspect sovereign-nix-amd64 >/dev/null 2>&1 || docker volume create sovereign-nix-amd64 >/dev/null
  # seccomp BPF often breaks under amd64 emulation on Apple Silicon — disable it.
  docker run --rm --platform linux/amd64 --security-opt seccomp=unconfined \
    -v "${ROOT}:/work" -v sovereign-nix-amd64:/nix -w /work nixos/nix sh -c '
    set -euo pipefail
    arch="$(uname -m)"
    echo "container_arch=$arch"
    test "$arch" = "x86_64"
    nix --extra-experimental-features "nix-command flakes" build .#packages.x86_64-linux.vm-dev-toplevel \
      --option sandbox false --option filter-syscalls false -L --out-link /work/result-m11a-x86
    test -e /work/result-m11a-x86/sw/bin/firefox
    echo EVAL_OK
  '
}

TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT
set +e
{
  echo "=== M11A install smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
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
  echo "# Evidence: M11A install scaffolding smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M11A-INSTALL-SCAFFOLD"
  echo "- Method: host structure + optional Docker eval of \`#vm-dev-x86_64\` toplevel"
  echo "- Known limitations: not UEFI install; not Calamares; not physical; ISO rebuild required to ship flake-bundle on media"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
exit "$rc"
