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
    "$6$HJd2OmeWwDQMwv7N$AtW0PNSqr8MIUf..vdEdjZuoHeMox0QkhPJ160ZxckRNlk7GeFCX5h9D4NbbQQAA2mR3WP2aHDR82/vGW65Tf/";

  system.nixos.label = "sovereign-home-m10-family";
}
