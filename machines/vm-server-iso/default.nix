{ lib, modulesPath, ... }:
{
  # Live media for Sovereign Home Server (headless installer / recovery).
  imports = [
    ../../modules/base.nix
    ../../modules/profiles/server.nix
    ../../modules/installer/flake-bundle.nix
    ../../users/owner
    (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
  ];

  networking.hostName = "sovereign-server-live";
  nixpkgs.hostPlatform = "aarch64-linux";

  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;

  # Install helper defaults to Personal; server media sets attr explicitly.
  environment.etc."sovereign-home/INSTALL-SERVER.txt".text = ''
    Sovereign Home Server live media

      sudo SOVEREIGN_FLAKE_ATTR=vm-server sovereign-install /mnt

    See docs/SERVER.md and docs/INSTALL.md.
  '';

  system.nixos.label = "sovereign-home-m13-server-iso";
  image.baseName = lib.mkForce "sovereign-server";
  isoImage.volumeID = lib.mkForce "SOVEREIGN_SRV";
}