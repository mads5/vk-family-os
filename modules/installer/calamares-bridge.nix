{
  pkgs,
  lib,
  ...
}:
# Bridge the Calamares UX gap (M11A): Calamares still installs a generic NixOS config.
# Until upstream flake persistence is proven, ship an explicit guided flake installer
# alongside Calamares and label the GUI path honestly.
let
  guided = pkgs.writeShellApplication {
    name = "sovereign-calamares-bridge";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.util-linux
    ];
    text = ''
      set -euo pipefail
      echo "Sovereign Home — guided flake install (Calamares bridge)"
      echo
      echo "Calamares graphical install does NOT yet prove Sovereign flake persistence."
      echo "This helper runs the supported path: sovereign-install after you mount disks."
      echo
      if ! command -v sovereign-install >/dev/null; then
        echo "FAIL: sovereign-install missing (rebuild live ISO with flake-bundle)" >&2
        exit 1
      fi
      if [[ ! -d /mnt/boot ]]; then
        echo "Mount target root at /mnt and ESP at /mnt/boot first (labels nixos + ESP)." >&2
        echo "See /etc/sovereign-home/INSTALL-FLAKE.txt and docs/INSTALL.md" >&2
        exit 2
      fi
      exec sudo -E sovereign-install /mnt
    '';
  };
in
{
  environment.systemPackages = [
    guided
    (pkgs.makeDesktopItem {
      name = "sovereign-install-flake";
      desktopName = "Install Sovereign Home (flake — supported)";
      comment = "Supported M11A path; Calamares GUI persistence is NOT TESTED";
      exec = "sovereign-calamares-bridge";
      categories = [
        "System"
        "Settings"
      ];
      terminal = true;
    })
  ];

  environment.etc."sovereign-home/CALAMARES.txt".text = ''
    Calamares is present on this live image for familiarity.
    Sovereign flake persistence via Calamares GUI: NOT TESTED / NOT CLAIMED.

    Supported install:
      Kickoff → "Install Sovereign Home (flake — supported)"
      or: sudo sovereign-install /mnt

    See docs/CALAMARES.md.
  '';
}
