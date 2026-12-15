{ lib, modulesPath, ... }:
{
  # Live Local AI lab ISO (M8) — Ollama localhost; not desktop / home-cloud.
  imports = [
    ../../modules/base.nix
    ../../modules/profiles/ai.nix
    ../../users/owner
    (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
  ];

  sovereign.ai.enable = true;

  networking.hostName = "sovereign-ai-live";
  nixpkgs.hostPlatform = "aarch64-linux";

  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;

  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.PermitRootLogin = "no";

  system.nixos.label = "sovereign-home-m8-ai-iso";
  image.baseName = lib.mkForce "sovereign-ai";
  isoImage.volumeID = lib.mkForce "SOVEREIGN_AI";
}
