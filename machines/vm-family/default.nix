{ lib, ... }:
{
  imports = [
    ../../modules/base.nix
    ../../modules/desktop-plasma.nix
    ../../modules/profiles/family.nix
    ../../users/family
  ];

  networking.hostName = "sovereign-family";

  nixpkgs.hostPlatform = "aarch64-linux";

  boot.initrd.availableKernelModules = [
    "virtio_pci"
    "virtio_blk"
    "virtio_scsi"
    "virtio_net"
    "xhci_pci"
    "usbhid"
  ];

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

  # Lab-only: family user is non-wheel; satisfy NixOS lockout assertion with root hash
  # (same disposable lab password as owner — rotate before real family use).
  users.users.root.initialHashedPassword =
    "$6$XetmSxQcm2GxFppk$euZq4orijRbrT16fhmWMyljUwaW4v7FWYoz4qHUblt.95sU6M4eh5INTp4EEyuoP.RmgK3JjL5o9gylGFQR.E.";

  system.nixos.label = "sovereign-home-m10-family";
}
