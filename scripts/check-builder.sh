#!/usr/bin/env bash
set -euo pipefail
echo "orb status: $(orb status 2>&1 || true)"
if docker info >/dev/null 2>&1; then
  echo "docker: OK"
  docker info | grep -Ei 'Server Version|Operating System|Architecture|CPUs|Total Memory' || true
else
  echo "docker: FAIL"
  docker info 2>&1 | tail -5 || true
fi
orb list 2>&1 | head -20 || true
