{ lib, modulesPath, ... }:
{
  # Live Kernel Lab ISO (M5) — stock kernel + build tools; not production / desktop / home-cloud.
  imports = [
    ../../modules/base.nix
    ../../modules/profiles/kernel-lab.nix
    ../../users/owner
    (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
  ];

  networking.hostName = "sovereign-klab-live";
  nixpkgs.hostPlatform = "aarch64-linux";

  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;

  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.PermitRootLogin = "no";

  environment.etc."sovereign-home/klab-README.txt".text = ''
    Kernel Lab (M5) — production Sovereign Home kernel patch count: ZERO (ADR-003).
    Build/boot experimental kernels only in this lab. See docs/KERNEL_LAB.md.
    Optional upstream tree: ../linux (do not copy product files into it).
  '';

  # Explicit: no boot.kernelPackages override on this ISO.
  system.nixos.label = "sovereign-home-m5-klab-iso";
  image.baseName = lib.mkForce "sovereign-klab";
  isoImage.volumeID = lib.mkForce "SOVEREIGN_KLAB";
}
