{ lib, ... }:
{
  # Disposable Local AI lab host (M8) — not desktop, not home-cloud.
  imports = [
    ../../modules/base.nix
    ../../modules/profiles/ai.nix
    ../../modules/capabilities/registry.nix
    ../../users/owner
  ];

  sovereign.ai.enable = true;

  networking.hostName = "sovereign-ai";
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

  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.PermitRootLogin = "no";

  system.nixos.label = "sovereign-home-m8-ai";
}
