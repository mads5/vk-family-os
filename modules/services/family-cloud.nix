{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.sovereign.familyCloud;
  lab = config.sovereign.lab;
  dataRoot = lab.dataRoot;
  secretsDir = "${dataRoot}/secrets";

  # Digests copied from Immich release compose (2026-12-15):
  # https://github.com/immich-app/immich/releases/latest/download/docker-compose.yml
  immichPostgresImage = "ghcr.io/immich-app/postgres:14-vectorchord0.4.3-pgvectors0.2.0@sha256:bcf63357191b76a916ae5eb93464d65c07511da41e3bf7a8416db519b40b1c23";
  immichValkeyImage = "docker.io/valkey/valkey:9@sha256:418652cfb58ef879d4978c33553735d7147016032d5aefaa14c828e611eb9dfd";

  mkReady = name: "${dataRoot}/data/${name}/.ready";

  # Gate podman-* units so missing markers fail closed.
  gatePodman = name: marker: {
    "podman-${name}" = {
      unitConfig.ConditionPathExists = marker;
    };
  };
in
{
  options.sovereign.familyCloud = {
    enable = lib.mkEnableOption "M7 family cloud providers on lab host (Nextcloud/Immich/Jellyfin)";

    nextcloud.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Official Nextcloud image (hub.docker.com/_/nextcloud).";
    };
    jellyfin.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Official Jellyfin image (jellyfin.org container docs).";
    };
    immich.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Official Immich stack images from Immich release compose.";
    };
  };

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      {
        assertions = [
          {
            assertion = lab.enable;
            message = "sovereign.familyCloud requires sovereign.lab.enable (M6).";
          }
        ];

        systemd.tmpfiles.rules = [
          "d ${secretsDir} 0700 root root -"
          "d ${dataRoot}/data/nextcloud 0750 root root -"
          "d ${dataRoot}/data/jellyfin/config 0750 root root -"
          "d ${dataRoot}/data/jellyfin/cache 0750 root root -"
          "d ${dataRoot}/data/jellyfin/media 0750 root root -"
          "d ${dataRoot}/data/immich/library 0750 root root -"
          "d ${dataRoot}/data/immich/postgres 0750 root root -"
          "d ${dataRoot}/data/immich/model-cache 0750 root root -"
          "d ${dataRoot}/backup/nextcloud 0750 root root -"
          "d ${dataRoot}/backup/jellyfin 0750 root root -"
          "d ${dataRoot}/backup/immich 0750 root root -"
        ];

        # Lab-only synthetic secrets (not in git). Created once if missing.
        systemd.services.sovereign-lab-secrets = {
          description = "Create synthetic lab secrets for M7 (disposable)";
          wantedBy = [ "multi-user.target" ];
          before = [
            "podman-nextcloud.service"
            "podman-jellyfin.service"
            "podman-immich-server.service"
          ];
          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
            ExecStart = pkgs.writeShellScript "sovereign-lab-secrets" ''
              set -euo pipefail
              mkdir -p ${secretsDir}
              chmod 0700 ${secretsDir}
              if [[ ! -f ${secretsDir}/immich.env ]]; then
                # Immich docs: DB_PASSWORD use only A-Za-z0-9; postgres image needs POSTGRES_*
                umask 077
                printf '%s\n' \
                  '# Synthetic lab secrets — rotate before any non-lab use. Never commit.' \
                  'DB_PASSWORD=LabOnlyImmichChangeMe9' \
                  'DB_USERNAME=postgres' \
                  'DB_DATABASE_NAME=immich' \
                  'DB_HOSTNAME=immich-database' \
                  'REDIS_HOSTNAME=immich-redis' \
                  'IMMICH_VERSION=v3' \
                  'POSTGRES_PASSWORD=LabOnlyImmichChangeMe9' \
                  'POSTGRES_USER=postgres' \
                  'POSTGRES_DB=immich' \
                  >${secretsDir}/immich.env
                chmod 0600 ${secretsDir}/immich.env
              fi
            '';
          };
        };

        environment.etc."sovereign-home/family-cloud-README.txt".text = ''
          M7 family cloud (lab only) — synthetic data.
          Enable a provider by: touch ${dataRoot}/data/<name>/.ready
          Names: nextcloud | jellyfin | immich
          Listen: :8080 Nextcloud, :2283 Immich, :8096 Jellyfin (firewall/Tailscale for privacy)
          Secrets: ${secretsDir}/ (lab-only; not in git)
          Upstream: docs/SERVICES.md
        '';

        # Lab QEMU hostfwd + private LAN smoke need these open; production still
        # relies on Tailscale / no public bind. Desktop profiles do not import this.
        networking.firewall.allowedTCPPorts = [
          8080
          8096
          2283
        ];

        # Immich stack resolves sibling container names (DB_HOSTNAME=immich-database).
        virtualisation.podman.defaultNetwork.settings.dns_enabled = true;

        # Dedicated network so Immich DNS works even when defaultNetwork DNS is off.
        systemd.services.podman-immich-network = lib.mkIf cfg.immich.enable {
          description = "Create podman network for Immich stack";
          wantedBy = [ "multi-user.target" ];
          before = [
            "podman-immich-database.service"
            "podman-immich-redis.service"
            "podman-immich-machine-learning.service"
            "podman-immich-server.service"
          ];
          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
            ExecStart = pkgs.writeShellScript "podman-immich-network" ''
              set -euo pipefail
              if ! ${pkgs.podman}/bin/podman network exists immich; then
                ${pkgs.podman}/bin/podman network create immich
              fi
            '';
          };
        };
      }

      (lib.mkIf cfg.nextcloud.enable {
        virtualisation.oci-containers.containers.nextcloud = {
          image = "docker.io/library/nextcloud:apache";
          # Explicit 0.0.0.0 so QEMU user-net hostfwd works (short "8080:80" may
          # still land on 127.0.0.1 depending on backend defaults).
          ports = [ "0.0.0.0:8080:80" ];
          volumes = [ "${dataRoot}/data/nextcloud:/var/www/html" ];
          autoStart = true;
        };
        systemd.services = gatePodman "nextcloud" (mkReady "nextcloud");
      })

      (lib.mkIf cfg.jellyfin.enable {
        virtualisation.oci-containers.containers.jellyfin = {
          image = "docker.io/jellyfin/jellyfin:latest";
          ports = [ "0.0.0.0:8096:8096" ];
          volumes = [
            "${dataRoot}/data/jellyfin/config:/config"
            "${dataRoot}/data/jellyfin/cache:/cache"
            "${dataRoot}/data/jellyfin/media:/media:ro"
          ];
          autoStart = true;
        };
        systemd.services = gatePodman "jellyfin" (mkReady "jellyfin");
      })

      (lib.mkIf cfg.immich.enable {
        virtualisation.oci-containers.containers = {
          immich-database = {
            image = immichPostgresImage;
            environmentFiles = [ "${secretsDir}/immich.env" ];
            volumes = [ "${dataRoot}/data/immich/postgres:/var/lib/postgresql/data" ];
            extraOptions = [
              "--network=immich"
              "--shm-size=128m"
            ];
            autoStart = true;
          };
          immich-redis = {
            image = immichValkeyImage;
            extraOptions = [ "--network=immich" ];
            autoStart = true;
          };
          immich-machine-learning = {
            image = "ghcr.io/immich-app/immich-machine-learning:v3";
            environmentFiles = [ "${secretsDir}/immich.env" ];
            volumes = [ "${dataRoot}/data/immich/model-cache:/cache" ];
            extraOptions = [ "--network=immich" ];
            autoStart = true;
          };
          immich-server = {
            image = "ghcr.io/immich-app/immich-server:v3";
            environmentFiles = [ "${secretsDir}/immich.env" ];
            ports = [ "0.0.0.0:2283:2283" ];
            volumes = [
              "${dataRoot}/data/immich/library:/data"
              "/etc/localtime:/etc/localtime:ro"
            ];
            extraOptions = [ "--network=immich" ];
            dependsOn = [
              "immich-redis"
              "immich-database"
            ];
            autoStart = true;
          };
        };

        systemd.services = lib.mkMerge [
          (gatePodman "immich-database" (mkReady "immich"))
          (gatePodman "immich-redis" (mkReady "immich"))
          (gatePodman "immich-machine-learning" (mkReady "immich"))
          (gatePodman "immich-server" (mkReady "immich"))
          {
            "podman-immich-server" = {
              after = [
                "podman-immich-database.service"
                "podman-immich-redis.service"
                "podman-immich-network.service"
                "sovereign-lab-secrets.service"
              ];
              requires = [
                "sovereign-lab-secrets.service"
                "podman-immich-network.service"
              ];
            };
            "podman-immich-database" = {
              after = [
                "sovereign-lab-secrets.service"
                "podman-immich-network.service"
              ];
              requires = [
                "sovereign-lab-secrets.service"
                "podman-immich-network.service"
              ];
            };
            "podman-immich-redis" = {
              after = [ "podman-immich-network.service" ];
              requires = [ "podman-immich-network.service" ];
            };
            "podman-immich-machine-learning" = {
              after = [
                "sovereign-lab-secrets.service"
                "podman-immich-network.service"
              ];
              requires = [
                "sovereign-lab-secrets.service"
                "podman-immich-network.service"
              ];
            };
          }
        ];
      })
    ]
  );
}
