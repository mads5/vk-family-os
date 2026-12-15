{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.sovereign.lab;
  dataRoot = cfg.dataRoot;
  readyMarker = "${dataRoot}/data/.ready";
in
{
  options.sovereign.lab = {
    enable = lib.mkEnableOption "Sovereign Home M6 lab infrastructure (Podman, storage layout, health)";

    dataRoot = lib.mkOption {
      type = lib.types.str;
      default = "/var/lib/sovereign-home/lab";
      description = "Lab data root (synthetic only). Subdirs: data/, backup/.";
    };

    enableTailscale = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Install/enable Tailscale client. Auth still requires out-of-band login (no secrets in git).";
    };

    enableDemo = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Fail-closed synthetic demo unit (no container pull).";
    };
  };

  config = lib.mkIf cfg.enable {
    # Runtime (ADR-006)
    virtualisation.podman.enable = true;
    virtualisation.oci-containers.backend = "podman";

    # Storage layout — synthetic lab paths only
    systemd.tmpfiles.rules = [
      "d ${dataRoot} 0750 root root -"
      "d ${dataRoot}/data 0750 root root -"
      "d ${dataRoot}/backup 0750 root root -"
    ];

    # Fail-closed demo: unit will not start unless the ready marker exists.
    # M7 providers should use RequiresMountsFor= / ConditionPathExists= the same way.
    systemd.services.sovereign-lab-demo = lib.mkIf cfg.enableDemo {
      description = "Sovereign lab fail-closed demo (synthetic)";
      wantedBy = [ "multi-user.target" ];
      unitConfig.ConditionPathExists = readyMarker;
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStart = pkgs.writeShellScript "sovereign-lab-demo-start" ''
          set -euo pipefail
          echo "LAB_DEMO_ACTIVE root=${dataRoot}"
          touch /run/sovereign-lab-demo.active
        '';
        ExecStop = pkgs.writeShellScript "sovereign-lab-demo-stop" ''
          rm -f /run/sovereign-lab-demo.active
        '';
      };
    };

    # Shared health pattern for M7: honest active/inactive from systemd (+ optional HTTP later).
    environment.systemPackages = [
      (pkgs.writeShellApplication {
        name = "sovereign-svc-health";
        text = ''
          set -euo pipefail
          usage() {
            echo "usage: sovereign-svc-health <unit-or-alias>" >&2
            echo "aliases: lab-demo nextcloud jellyfin immich immich-server immich-database immich-redis immich-ml" >&2
            exit 2
          }
          [[ $# -eq 1 ]] || usage
          unit="$1"
          case "$unit" in
          lab-demo) unit="sovereign-lab-demo.service" ;;
          nextcloud) unit="podman-nextcloud.service" ;;
          jellyfin) unit="podman-jellyfin.service" ;;
          immich|immich-server) unit="podman-immich-server.service" ;;
          immich-database) unit="podman-immich-database.service" ;;
          immich-redis) unit="podman-immich-redis.service" ;;
          immich-ml) unit="podman-immich-machine-learning.service" ;;
          esac
          if systemctl is-active --quiet "$unit"; then
            echo -e "$unit\tactive"
            exit 0
          fi
          # inactive/failed/missing are all "not healthy" — never fake green
          state="$(systemctl is-active "$unit" 2>/dev/null || echo missing)"
          echo -e "$unit\t$state"
          exit 1
        '';
      })
    ];

    # Tailscale client present; login is manual (BLOCKED without owner auth).
    services.tailscale.enable = lib.mkIf cfg.enableTailscale true;

    environment.etc."sovereign-home/lab-README.txt".text = ''
      Sovereign Home lab data root: ${dataRoot}
      - ${dataRoot}/data/   service payloads (synthetic in M6)
      - ${dataRoot}/backup/ backup staging (synthetic)
      Ready marker for fail-closed demo: ${readyMarker}
      Create marker only on disposable lab hosts: touch ${readyMarker}
    '';
  };
}
