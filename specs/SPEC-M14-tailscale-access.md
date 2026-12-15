# SPEC-M14: Authenticated private access

## Requirement IDs

REQ-REMOTE-ACCESS, REQ-TAILSCALE, REQ-MOBILE-CLIENTS

## Outcome

Tailscale-based private connectivity with documented enrollment and revoke.

## Acceptance

1. `sovereign.tailscale` module with optional `authKeyFile`.
2. Connectivity docs for desktop and mobile.
3. Authenticated independent-client test — requires owner account (**BLOCKED** without auth).

## Status

IMPLEMENTED client + docs; auth connectivity **BLOCKED**.
