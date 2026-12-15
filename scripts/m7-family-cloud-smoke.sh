#!/usr/bin/env bash
# M7 family cloud smoke: structure + optional Docker nix eval of vm-lab.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-host}" # host | eval
RESULTS="${RESULTS:-$ROOT/releases/qemu-smoke/m7-family-cloud-results.txt}"
EVIDENCE="$ROOT/tests/evidence/M7-family-cloud-smoke.md"

run_host() {
  echo "=== host structure ==="
  test -f "$ROOT/specs/SPEC-M7-family-services.md"
  test -f "$ROOT/modules/services/family-cloud.nix"
  grep -q 'docker.io/library/nextcloud' "$ROOT/modules/services/family-cloud.nix"
  grep -q 'docker.io/jellyfin/jellyfin' "$ROOT/modules/services/family-cloud.nix"
  grep -q 'ghcr.io/immich-app/immich-server' "$ROOT/modules/services/family-cloud.nix"
  grep -q 'ghcr.io/immich-app/immich-machine-learning' "$ROOT/modules/services/family-cloud.nix"
  grep -q 'ghcr.io/immich-app/postgres' "$ROOT/modules/services/family-cloud.nix"
  grep -q 'docker.io/valkey/valkey' "$ROOT/modules/services/family-cloud.nix"
  grep -q 'ConditionPathExists' "$ROOT/modules/services/family-cloud.nix"
  grep -q '127.0.0.1:8080' "$ROOT/modules/services/family-cloud.nix"
  grep -q '127.0.0.1:2283' "$ROOT/modules/services/family-cloud.nix"
  grep -q '127.0.0.1:8096' "$ROOT/modules/services/family-cloud.nix"
  grep -q 'family-cloud.nix' "$ROOT/machines/vm-lab/default.nix"
  if grep -q 'family-cloud' "$ROOT/modules/profiles/personal.nix" 2>/dev/null; then
    echo "FAIL: personal must not import family-cloud"
    exit 1
  fi
  echo "HOST_STRUCTURE_OK"
}

run_eval() {
  echo "=== nix eval vm-lab with M7 (docker) ==="
  docker volume inspect sovereign-nix >/dev/null 2>&1 || docker volume create sovereign-nix >/dev/null
  docker run --rm \
    -v "${ROOT}:/work" \
    -v sovereign-nix:/nix \
    -w /work \
    nixos/nix \
    sh -c '
      set -euo pipefail
      nix --extra-experimental-features "nix-command flakes" build .#vm-lab-toplevel \
        --option sandbox false -L --out-link /work/result-lab-m7
      test -e /work/result-lab-m7/sw/bin/sovereign-svc-health
      test -e /work/result-lab-m7/sw/bin/podman
      # Unit files present for gated providers
      test -e /work/result-lab-m7/etc/systemd/system/podman-nextcloud.service \
        || test -e /work/result-lab-m7/etc/systemd/system/podman-nextcloud.service.d/*  \
        || ls /work/result-lab-m7/etc/systemd/system/podman-*.service >/tmp/podman-units
      ls /work/result-lab-m7/etc/systemd/system/podman-*.service | tee /tmp/podman-units
      grep -q nextcloud /tmp/podman-units
      grep -q jellyfin /tmp/podman-units
      grep -q immich /tmp/podman-units
      echo EVAL_OK
      readlink -f /work/result-lab-m7
    '
}

TMP_OUT="$(mktemp)"
trap 'rm -f "$TMP_OUT"' EXIT
set +e
{
  echo "=== M7 family cloud smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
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
} >"$TMP_OUT" 2>&1
smoke_rc=$?
set -e
tee "$RESULTS" <"$TMP_OUT"

STATUS=FAILED
if grep -q 'EVAL_OK' "$RESULTS"; then
  STATUS=VERIFIED
elif grep -q 'HOST_STRUCTURE_OK' "$RESULTS"; then
  STATUS=PARTIAL
fi

{
  echo "# Evidence: M7 family cloud smoke"
  echo
  echo "- Status: **${STATUS}**"
  echo "- Source revision: $(git -C "$ROOT" rev-parse --short HEAD)"
  echo "- Mode: $MODE"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M7-FAMILY-CLOUD-SMOKE"
  echo "- Known limitations: eval does not pull/run images; ready markers gate runtime; Tailscale/auth not exercised; synthetic secrets only"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
[[ "$smoke_rc" -eq 0 ]] || exit "$smoke_rc"
if [[ "$MODE" == "eval" ]]; then
  [[ "$STATUS" == "VERIFIED" ]]
else
  [[ "$STATUS" == "VERIFIED" || "$STATUS" == "PARTIAL" ]]
fi
