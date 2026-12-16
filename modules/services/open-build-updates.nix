{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.sovereign.updates;
  flakeUrl = cfg.flakeUrl;
  defaultAttr = cfg.defaultAttr;
  updateScript = pkgs.writeShellApplication {
    name = "vk-os-update";
    runtimeInputs = [
      pkgs.nix
      pkgs.git
    ];
    text = ''
      set -euo pipefail
      ATTR="''${VK_OS_FLAKE_ATTR:-${defaultAttr}}"
      FLAKE="''${VK_OS_FLAKE:-${flakeUrl}}"
      if [[ "''${1:-}" == "-h" || "''${1:-}" == "--help" ]]; then
        cat <<EOF
      vk-os-update — apply VK OS open-build updates (SPEC-M23)

      Default flake: ${flakeUrl}
      Default attr:  ${defaultAttr}

      Override: VK_OS_FLAKE=... VK_OS_FLAKE_ATTR=vm-dev vk-os-update
      Local clone:  VK_OS_FLAKE=/path/to/vk-family-os vk-os-update

      Family machines: run manually (no auto-upgrade).
      Rollback: reboot → previous generation.
      Docs: docs/UPDATES.md
      EOF
        exit 0
      fi
      if [[ "$(id -u)" -ne 0 ]]; then
        echo "Run as root: sudo vk-os-update" >&2
        exit 1
      fi
      echo "Updating from $FLAKE#$ATTR ..."
      nixos-rebuild switch --flake "$FLAKE#$ATTR"
    '';
  };
in
{
  options.sovereign.updates = {
    enable = lib.mkEnableOption "VK OS open-build update helper (SPEC-M23)";

    flakeUrl = lib.mkOption {
      type = lib.types.str;
      default = "github:mads5/vk-family-os";
      description = "Open-build flake URL (main branch is the channel).";
    };

    defaultAttr = lib.mkOption {
      type = lib.types.str;
      default = "vm-dev";
      description = "Default nixosConfigurations attr for vk-os-update.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ updateScript ];

    environment.etc."sovereign-home/UPDATES.txt".text = ''
      VK OS — Open-build updates (SPEC-M23)
      =====================================

      Channel: ${flakeUrl} (branch main)
      Helper:  sudo vk-os-update
      Attr:    ${defaultAttr} (override with VK_OS_FLAKE_ATTR)

      Family: manual updates only — no silent auto-upgrade.
      Rollback: boot menu → older generation.
      Full docs: docs/UPDATES.md in the vk-family-os repo.
    '';
  };
}
