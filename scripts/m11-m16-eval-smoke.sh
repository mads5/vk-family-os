#!/usr/bin/env bash
# Eval smoke for M12–M16 configs (aarch64). Does not claim runtime/auth.
set -euo pipefail
# Ensure failures propagate when piped to tee
set -o pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORKDIR="$ROOT/releases/qemu-smoke"
EVIDENCE="$ROOT/tests/evidence/M11-M16-eval-smoke.md"
RESULTS="$WORKDIR/m11-m16-eval-results.txt"
mkdir -p "$WORKDIR"
REV="$(git -C "$ROOT" rev-parse --short HEAD)"

{
  echo "=== M11-M16 eval smoke $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
  echo "REV=$REV"
} | tee "$RESULTS"

run_build() {
  local attr="$1"
  local outlink="result-m11m16-${attr}"
  echo "BUILD $attr" | tee -a "$RESULTS"
  docker volume inspect sovereign-nix >/dev/null 2>&1 || docker volume create sovereign-nix >/dev/null
  docker run --rm \
    -v "${ROOT}:/work" \
    -v sovereign-nix:/nix \
    -w /work \
    nixos/nix \
    nix --extra-experimental-features "nix-command flakes" build ".#${attr}" \
      --option sandbox false -L --out-link "/work/${outlink}"
  echo "OK $attr" | tee -a "$RESULTS"
}

run_build vm-dev-toplevel
run_build vm-family-toplevel
run_build vm-server-toplevel
run_build vm-dev-rdp-toplevel

# Spot-check first-boot + remote desktop units exist in built closures
for link in result-m11m16-vm-dev-toplevel result-m11m16-vm-server-toplevel result-m11m16-vm-dev-rdp-toplevel; do
  [[ -L "$ROOT/$link" ]] || continue
  echo "SCAN $link" | tee -a "$RESULTS"
  find -L "$ROOT/$link" -name '*sovereign-first-boot*' 2>/dev/null | head -3 | tee -a "$RESULTS" || true
done

if find -L "$ROOT/result-m11m16-vm-dev-rdp-toplevel" -name '*xrdp*' 2>/dev/null | head -1 | tee -a "$RESULTS" | grep -q .; then
  echo "XRDP_PRESENT" | tee -a "$RESULTS"
fi

STATUS=VERIFIED
{
  echo "# Evidence: M11–M16 configuration eval"
  echo
  echo "- Status: **${STATUS}** (eval/toplevel only)"
  echo "- Source revision: $REV"
  echo "- Date (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Test id: TEST-M11-M16-EVAL"
  echo "- Method: docker nixos/nix build of vm-dev, vm-family, vm-server, vm-dev-rdp toplevels"
  echo "- Known limitations: not install; not Tailscale auth; not Calamares; not physical; not phone clients"
  echo
  echo '```'
  cat "$RESULTS"
  echo '```'
} >"$EVIDENCE"

echo "STATUS=$STATUS"
echo "Evidence: $EVIDENCE"
