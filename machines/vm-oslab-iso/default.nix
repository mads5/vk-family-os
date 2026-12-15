{ lib, modulesPath, ... }:
{
  # Live Open Source Lab ISO (M4) — evaluation host, not desktop / home-cloud.
  imports = [
    ../../modules/base.nix
    ../../modules/profiles/lab.nix
    ../../users/owner
    (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
  ];

  networking.hostName = "sovereign-oslab-live";
  nixpkgs.hostPlatform = "aarch64-linux";

  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;

  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.PermitRootLogin = "no";

  # Document synthetic candidate workflow on the live media itself.
  environment.etc."sovereign-home/oslab-README.txt".text = ''
    Open Source Lab (M4) — discover → isolate → try → promote/remove
    See /etc/sovereign-home/oslab-README.txt and docs/LAB.md
    Synthetic data only. Discard this VM when done.
  '';

  system.nixos.label = "sovereign-home-m4-oslab-iso";
  image.baseName = lib.mkForce "sovereign-oslab";
  isoImage.volumeID = lib.mkForce "SOVEREIGN_OSLAB";
}
