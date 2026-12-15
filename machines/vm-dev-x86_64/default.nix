{ lib, ... }:
{
  # Installed Personal edition reference for x86_64 (M11A).
  # Used by flake install from live ISO — not the live image itself.
  imports = [
    ../../modules/base.nix
    ../../modules/desktop-plasma.nix
    ../../modules/profiles/personal.nix
    ../../users/owner
  ];

  networking.hostName = "sovereign-vm";
  nixpkgs.hostPlatform = "x86_64-linux";

  boot.initrd.availableKernelModules = [
    "virtio_pci"
    "virtio_blk"
    "virtio_scsi"
    "virtio_net"
    "xhci_pci"
    "usbhid"
    "ahci"
    "nvme"
    "usb_storage"
    "sd_mod"
  ];

  # Installer / smoke must label root `nixos` and ESP `ESP` (same as aarch64 persist path).
  fileSystems."/" = lib.mkDefault {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
  fileSystems."/boot" = lib.mkDefault {
    device = "/dev/disk/by-label/ESP";
    fsType = "vfat";
  };

  services.displayManager.autoLogin.enable = false;

  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.PermitRootLogin = "no";

  system.nixos.label = "sovereign-home-m11a-personal-x86_64";
}
