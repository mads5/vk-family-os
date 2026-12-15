{ lib, ... }:
{
  # Persistent Sovereign Home Server target (M13) — not a renamed lab toy.
  imports = [
    ../../modules/base.nix
    ../../modules/profiles/server.nix
    ../../users/owner
  ];

  networking.hostName = "sovereign-server";
  nixpkgs.hostPlatform = "aarch64-linux";

  programs.zsh.enable = true;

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

  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.PermitRootLogin = "no";

  system.nixos.label = "sovereign-home-m13-server";
}
