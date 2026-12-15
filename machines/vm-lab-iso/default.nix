{ lib, modulesPath, ... }:
{
  # Live/lab ISO: M6+M7 headless cloud host (not the family desktop).
  imports = [
    ../../modules/base.nix
    ../../modules/services/lab-infra.nix
    ../../modules/services/family-cloud.nix
    ../../users/owner
    (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
  ];

  sovereign.lab.enable = true;
  sovereign.familyCloud.enable = true;
  programs.zsh.enable = true;

  networking.hostName = "sovereign-lab-live";
  nixpkgs.hostPlatform = "aarch64-linux";

  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;

  # Smoke access on live media
  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.PermitRootLogin = "no";

  system.nixos.label = "sovereign-home-m7-lab-iso";
  image.baseName = lib.mkForce "sovereign-lab";
  isoImage.volumeID = lib.mkForce "SOVEREIGN_LAB";
}
