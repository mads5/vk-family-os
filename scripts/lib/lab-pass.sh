# shellcheck shell=bash
# Load disposable lab password for smoke scripts. Never commit the real value.
#
# Prefer (in order):
#   1. VK_LAB_PASSWORD environment variable
#   2. secrets/lab-password (gitignored)
#
# Create locally:  printf '%s\n' 'your-lab-password' > secrets/lab-password && chmod 600 secrets/lab-password

lab_pass_load() {
  if [[ -n "${VK_LAB_PASSWORD:-}" ]]; then
    LAB_PASS="$VK_LAB_PASSWORD"
    return 0
  fi
  local root="${ROOT:-}"
  if [[ -z "$root" ]]; then
    root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
  fi
  local f="$root/secrets/lab-password"
  if [[ -f "$f" ]]; then
    LAB_PASS="$(tr -d '\r\n' <"$f")"
    if [[ -n "$LAB_PASS" ]]; then
      return 0
    fi
  fi
  echo "FAIL: set VK_LAB_PASSWORD or create secrets/lab-password (see secrets/README.md)" >&2
  return 1
}
