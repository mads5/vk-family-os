{
  self,
  pkgs,
  lib,
  ...
}:
let
  # Minimal flake tree for offline/guest install (no ISOs, evidence, or smoke logs).
  flakeStage = pkgs.runCommand "sovereign-home-flake-stage" { } ''
    mkdir -p "$out"
    cp -a ${self}/flake.nix ${self}/flake.lock "$out/"
    cp -a ${self}/modules ${self}/machines ${self}/users "$out/"
  '';

  installHelper = pkgs.writeShellApplication {
    name = "sovereign-install";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.util-linux
      pkgs.nix
    ];
    text = ''
      set -euo pipefail
      ROOT_MNT="''${1:-/mnt}"
      FLAKE_ATTR="''${SOVEREIGN_FLAKE_ATTR:-}"
      FLAKE_DIR="/etc/sovereign-home/flake"

      if [[ ! -f "$FLAKE_DIR/flake.nix" ]]; then
        echo "FAIL: missing bundled flake at $FLAKE_DIR" >&2
        exit 1
      fi

      if [[ -z "$FLAKE_ATTR" ]]; then
        case "$(uname -m)" in
          x86_64|amd64) FLAKE_ATTR="vm-dev-x86_64" ;;
          aarch64|arm64) FLAKE_ATTR="vm-dev" ;;
          *)
            echo "FAIL: set SOVEREIGN_FLAKE_ATTR for arch $(uname -m)" >&2
            exit 1
            ;;
        esac
      fi

      if [[ ! -d "$ROOT_MNT/boot" ]]; then
        echo "FAIL: $ROOT_MNT does not look mounted (expected $ROOT_MNT/boot)" >&2
        echo "Partition, format, label root 'nixos' + ESP 'ESP', mount root→$ROOT_MNT and ESP→$ROOT_MNT/boot" >&2
        exit 1
      fi

      echo "sovereign-install: flake $FLAKE_DIR#$FLAKE_ATTR → $ROOT_MNT"
      nixos-install \
        --flake "$FLAKE_DIR#$FLAKE_ATTR" \
        --root "$ROOT_MNT" \
        --no-channel-copy \
        --no-root-passwd \
        -v

      echo "SOVEREIGN_INSTALL_OK attr=$FLAKE_ATTR"
      echo "NOTE: Calamares GUI path is separately tracked; this is the supported flake install helper (M11A)."
    '';
  };
in
{
  # Available in live ISO environment for M11A scripted installs.
  environment.etc."sovereign-home/flake".source = flakeStage;
  environment.etc."sovereign-home/INSTALL-FLAKE.txt".text = ''
    Sovereign Home — flake install helper (M11A)

    Supported path (proven direction): partition disk, label root "nixos" and ESP "ESP",
    mount at /mnt and /mnt/boot, then:

      sudo sovereign-install /mnt

    Architecture defaults (Personal):
      x86_64  → #vm-dev-x86_64
      aarch64 → #vm-dev

    Other editions:
      Server:  SOVEREIGN_FLAKE_ATTR=vm-server sudo -E sovereign-install /mnt
      Family:  SOVEREIGN_FLAKE_ATTR=vm-family sudo -E sovereign-install /mnt

    Override: SOVEREIGN_FLAKE_ATTR=... sudo -E sovereign-install /mnt

    Calamares graphical install → Sovereign persistence is NOT YET VERIFIED.
    See docs/CALAMARES.md, docs/DEPLOYMENT_GAP_AUDIT.md, specs/SPEC-M11A-installable-os.md.
  '';

  environment.systemPackages = [ installHelper ];
}
