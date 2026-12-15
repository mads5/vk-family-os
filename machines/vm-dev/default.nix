{ lib, modulesPath, ... }:
{
  imports = [
    ../../modules/base.nix
    ../../modules/desktop-plasma.nix
    ../../modules/profiles/personal.nix
    ../../users/owner
  ];

  networking.hostName = "sovereign-vm";

  # Provisional aarch64 VM target — physical HW unverified
  nixpkgs.hostPlatform = "aarch64-linux";

  # QEMU/OrbStack guests typically use virtio
  boot.initrd.availableKernelModules = [
    "virtio_pci"
    "virtio_blk"
    "virtio_scsi"
    "virtio_net"
    "xhci_pci"
    "usbhid"
  ];

  # Defaults for eval/toplevel; image/ISO modules may override.
  fileSystems."/" = lib.mkDefault {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
  fileSystems."/boot" = lib.mkDefault {
    device = "/dev/disk/by-label/ESP";
    fsType = "vfat";
  };

  # Autologin off — verify real login path
  services.displayManager.autoLogin.enable = false;

  # Lab/VM smoke access (password still required for sudo; rotate before family use)
  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.PermitRootLogin = "no";

  system.nixos.label = "sovereign-home-m1";
}
