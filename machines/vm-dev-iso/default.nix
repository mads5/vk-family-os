{ lib, modulesPath, ... }:
{
  imports = [
    ../../modules/base.nix
    ../../modules/desktop-plasma.nix
    ../../modules/profiles/personal.nix
    ../../modules/installer/flake-bundle.nix
    ../../modules/installer/calamares-bridge.nix
    ../../users/owner
    # Graphical installer / live media (Plasma)
    (modulesPath + "/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix")
  ];

  networking.hostName = "sovereign-live";
  nixpkgs.hostPlatform = "aarch64-linux";

  # Live image: do not require EFI var writes
  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;

  # Live installer enables autologin; keep upstream behavior for the ISO.
  # Installed systems (vm-dev) keep autologin disabled.

  system.nixos.label = "sovereign-home-m1-iso";

  # ISO-specific: include channel copy helper when present
  # nixpkgs 25.11+: isoBaseName renamed to image.baseName
  image.baseName = lib.mkForce "sovereign-home";
  isoImage.volumeID = lib.mkForce "SOVEREIGN_HOME";
}
