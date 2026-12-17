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
  mode = cfg.mode;
  updateScript = pkgs.writeShellApplication {
    name = "vk-os-update";
    runtimeInputs = [
      pkgs.nix
      pkgs.git
    ];
    text = ''
      set -euo pipefail
      MODE="''${VK_OS_UPDATE_MODE:-${mode}}"
      ATTR="''${VK_OS_FLAKE_ATTR:-${defaultAttr}}"
      FLAKE="''${VK_OS_FLAKE:-${flakeUrl}}"
      if [[ "''${1:-}" == "-h" || "''${1:-}" == "--help" ]]; then
        cat <<EOF
      vk-os-update — apply VK OS open-build updates (SPEC-M23)

      Mode:          ${mode}  (override VK_OS_UPDATE_MODE=system|flake)
      Default flake: ${flakeUrl}
      Default attr:  ${defaultAttr}

      system mode — nixos-rebuild switch using /etc/nixos (OrbStack / local overlay; fast)
      flake mode  — nixos-rebuild switch --flake <url>#<attr> (full edition rebuild)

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
      case "$MODE" in
        system)
          echo "Updating from /etc/nixos (system mode — not a full github:#vm-dev rebuild) ..."
          nixos-rebuild switch
          ;;
        flake)
          echo "Updating from $FLAKE#$ATTR ..."
          echo "Note: this builds a full NixOS edition and can take a long time / many GiB."
          nixos-rebuild switch --flake "$FLAKE#$ATTR"
          ;;
        *)
          echo "Unknown mode: $MODE (use system or flake)" >&2
          exit 1
          ;;
      esac
    '';
  };
in
{
  options.sovereign.updates = {
    enable = lib.mkEnableOption "VK OS open-build update helper (SPEC-M23)";

    mode = lib.mkOption {
      type = lib.types.enum [
        "flake"
        "system"
      ];
      default = "flake";
      description = ''
        flake: rebuild from github flake attr (full edition).
        system: rebuild from /etc/nixos only (OrbStack guest overlay — preferred there).
      '';
    };

    flakeUrl = lib.mkOption {
      type = lib.types.str;
      default = "github:mads5/vk-family-os";
      description = "Open-build flake URL (main branch is the channel).";
    };

    defaultAttr = lib.mkOption {
      type = lib.types.str;
      default = "vm-dev";
      description = "Default nixosConfigurations attr for flake mode.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ updateScript ];

    environment.etc."sovereign-home/UPDATES.txt".text = ''
      VK OS — Open-build updates (SPEC-M23)
      =====================================

      Mode:    ${mode}
      Channel: ${flakeUrl} (branch main)
      Helper:  sudo vk-os-update

      OrbStack / overlay guests use mode=system (fast local /etc/nixos switch).
      Full ISO/edition machines use mode=flake (#${defaultAttr}).

      Family: manual updates only — no silent auto-upgrade.
      Rollback: boot menu → older generation.
      Full docs: docs/UPDATES.md in the vk-family-os repo.
    '';
  };
}
