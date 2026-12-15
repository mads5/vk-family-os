# SPEC-M16: Remote desktop

## Requirement IDs

REQ-REMOTE-ACCESS, REQ-OWNER-UX, REQ-PRIVACY

## Outcome

Secure remote access to Sovereign Linux desktop without public RDP exposure by default.

## Acceptance

1. `sovereign.remoteDesktop` with xrdp (default) and krdp-attended option.
2. `#vm-dev-rdp` eval target.
3. Docs prefer Tailscale; `openFirewall` default false.

## Status

IMPLEMENTED; eval/runtime evidence in BUILD_STATUS.
