# SPEC-M11C: Release artifacts

## Requirement IDs

REQ-RELEASE, REQ-INSTALL-ARTIFACT, REQ-REPRO

## Outcome

Checksummed ISOs + manifest + install docs; no ISO blobs committed to git.

## Acceptance

1. `releases/*.iso.sha256` and `releases/MANIFEST.md` current for built media.
2. `scripts/release-manifest.sh` regenerates checksums/manifest from on-disk ISOs.
3. `docs/INSTALL.md` documents build/USB/install.

## Status

IMPLEMENTED tooling; artifact freshness depends on last local build.
