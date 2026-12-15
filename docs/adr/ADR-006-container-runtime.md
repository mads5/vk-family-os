# ADR-006: Podman for home-cloud containers

## Status

Accepted (2026-12-15)

## Decision

M6–M7 lab/home-cloud workloads use **Podman** via NixOS `virtualisation.podman` and `virtualisation.oci-containers` (backend = podman). No Kubernetes. No Docker daemon as the production path.

## Why

- Rootless-capable, systemd-friendly, upstream NixOS support
- Matches “containers on NixOS” without a second orchestrator
- Desktop remains independent if containers stop

## Reconsideration triggers

- Demonstrated need for a feature Podman cannot provide for family services
- Upstream NixOS path for a service requires Docker-only APIs and no viable Podman equivalent
- Resource budget on family hardware proven insufficient under Podman (then re-evaluate, do not silently switch)

## Consequences

- Pin images from **official upstream docs only** at M7
- Health checks must report honest down/unavailable — never fake green
- Secrets stay out of git; auth material for Tailscale/services is host-local
