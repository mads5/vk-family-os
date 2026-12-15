{ lib, ... }:
{
  # Disposable lab host for M6 private infra — not the family desktop.
  imports = [
    ../../modules/base.nix
    ../../modules/services/lab-infra.nix
    ../../modules/services/family-cloud.nix
    ../../users/owner
  ];

  sovereign.lab.enable = true;
  sovereign.familyCloud.enable = true;

  # owner user defaults to zsh — enable the program so PATH/login work
  programs.zsh.enable = true;

  networking.hostName = "sovereign-lab";
  nixpkgs.hostPlatform = "aarch64-linux";

  boot.initrd.availableKernelModules = [
    "virtio_pci"
    "virtio_blk"
    "virtio_scsi"
    "virtio_net"
  ];

  fileSystems."/" = lib.mkDefault {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
  fileSystems."/boot" = lib.mkDefault {
    device = "/dev/disk/by-label/ESP";
    fsType = "vfat";
  };

  # Headless lab: no Plasma — proves infra is not the desktop.
  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.PermitRootLogin = "no";

  system.nixos.label = "sovereign-home-m7-lab";
}
