# SPEC-M23: Open-build updates

## Specification ID

SPEC-M23-open-build-updates

## Original requirement IDs

REQ-OPEN-BUILD-UPDATES, REQ-UPDATES, REQ-RELEASE, REQ-REPRO, REQ-OWNER-AWAY

## User outcome

Every improvement that lands on the open GitHub `main` branch is the **update channel** for open builds: installed VK systems can rebuild from that flake, and published ISO/manifest artifacts can be refreshed from the same revision. Family machines stay on **manual** updates (no silent auto-upgrade while the owner is away).

## Scope

- Document open-build policy: `github:mads5/vk-family-os` `main` = channel
- Owner/tech update helper (`vk-os-update`) pointing at that flake
- Ship script for maintainers: push gate + optional ISO rebuild + `release-manifest.sh`
- CI on push/PR: flake metadata / light eval so open builds stay healthy
- REQ + BUILD_STATUS + UPDATES.md
- Family: `system.autoUpgrade` remains off by default

## Exclusions

- Automatic multi-GB ISO CI publishes (human or gated job; artifacts stay out of git)
- Forced auto-upgrade on family edition
- Secrets in CI or git
- Claiming physical update VERIFIED without a rebuild smoke on a real disk

## Acceptance

| Check | Evidence bar |
|-------|----------------|
| Policy documented | `docs/UPDATES.md` |
| Update helper on personal (and available docs for family tech) | module + `/etc` |
| Ship script exists | `scripts/ship-open-build.sh` |
| CI workflow on main/PR | `.github/workflows/open-build.yml` |
| REQ-OPEN-BUILD-UPDATES registered | `docs/REQUIREMENTS.md` |

## Risks

- Open builds lag if improvements stay on a dirty local tree (must push `main`)
- Flake `github:` rebuilds need network + Nix on the target
