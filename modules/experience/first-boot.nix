{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.sovereign.firstBoot;
  stateDir = "/var/lib/sovereign-home/first-boot";
  doneMarker = "${stateDir}/completed";
  identityFile = "/etc/sovereign-home/machine-identity.json";
in
{
  options.sovereign.firstBoot = {
    enable = lib.mkEnableOption "M12 first-boot onboarding helpers (identity + welcome)";

    edition = lib.mkOption {
      type = lib.types.str;
      default = "personal";
      description = "Edition label written into machine identity (personal|family|server).";
    };

    profile = lib.mkOption {
      type = lib.types.str;
      default = "personal";
      description = "Primary profile name recorded at first boot.";
    };
  };

  config = lib.mkIf cfg.enable {
    systemd.tmpfiles.rules = [
      "d /var/lib/sovereign-home 0755 root root -"
      "d ${stateDir} 0755 root root -"
      "d /etc/sovereign-home 0755 root root -"
    ];

    # One-shot: write durable machine identity once per installed system.
    systemd.services.sovereign-first-boot = {
      description = "Sovereign Home first-boot identity (M12)";
      wantedBy = [ "multi-user.target" ];
      after = [ "local-fs.target" ];
      unitConfig.ConditionPathExists = "!${doneMarker}";
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStart = pkgs.writeShellScript "sovereign-first-boot" ''
          set -euo pipefail
          MID="$(cat /etc/machine-id 2>/dev/null || echo unknown)"
          HOST="$(hostname 2>/dev/null || echo sovereign)"
          TS="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
          umask 022
          printf '%s\n' \
            '{' \
            "  \"schema\": \"sovereign-home.machine-identity/v1\"," \
            "  \"machineId\": \"$MID\"," \
            "  \"hostname\": \"$HOST\"," \
            "  \"edition\": \"${cfg.edition}\"," \
            "  \"profile\": \"${cfg.profile}\"," \
            "  \"firstBootAt\": \"$TS\"" \
            '}' > ${identityFile}
          mkdir -p ${stateDir}
          touch ${doneMarker}
          echo "SOVEREIGN_FIRST_BOOT_OK edition=${cfg.edition} profile=${cfg.profile}"
        '';
      };
    };

    environment.etc."sovereign-home/FIRST-BOOT.txt".text = ''
      Sovereign Home — first boot (M12)

      After install, the system records a machine identity at:
        ${identityFile}

      Owner checklist:
        1. Log in as your account (lab: owner).
        2. Change any disposable lab passwords before family use.
        3. Optional: enroll Tailscale (see docs/CONNECTIVITY.md) — auth is out-of-band.
        4. Optional: enable remote desktop only on trusted networks (docs/REMOTE_DESKTOP.md).
        5. Open Kickoff → Sovereign workspaces for daily use.

      Family edition: keep owner available for recovery; see docs/FAMILY.md.
      Server edition: enable service .ready markers only after storage is mounted.
    '';

    environment.systemPackages = [
      (pkgs.writeShellApplication {
        name = "sovereign-identity";
        text = ''
          set -euo pipefail
          if [[ -f ${identityFile} ]]; then
            cat ${identityFile}
          else
            echo "identity not written yet (first-boot pending)" >&2
            exit 1
          fi
        '';
      })
    ];
  };
}
