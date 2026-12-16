{ lib, modulesPath, ... }:
{
  imports = [
    ../../modules/base.nix
    ../../modules/desktop-plasma.nix
    ../../modules/profiles/personal.nix
    ../../modules/installer/flake-bundle.nix
    ../../modules/installer/calamares-bridge.nix
    ../../users/owner
    (modulesPath + "/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix")
  ];

  networking.hostName = "sovereign-live";
  nixpkgs.hostPlatform = "x86_64-linux";

  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;
  system.nixos.label = "sovereign-home-m1-iso-x86_64";

  image.baseName = lib.mkForce "sovereign-home";
  isoImage.volumeID = lib.mkForce "SOVEREIGN_HOME";
}
