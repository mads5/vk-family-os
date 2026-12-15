{ lib, pkgs, ... }:
{
  # Sovereign Home — foundation defaults (boring core)
  system.stateVersion = "26.11";

  time.timeZone = lib.mkDefault "UTC";
  i18n.defaultLocale = lib.mkDefault "en_US.UTF-8";

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    trusted-users = [ "root" "@wheel" ];
  };

  # Production kernel: distribution default, zero custom patches (ADR-003)
  # boot.kernelPackages left at NixOS default unless a machine overrides.

  networking.firewall.enable = true;
  networking.networkmanager.enable = lib.mkDefault true;

  users.mutableUsers = false;

  environment.systemPackages = with pkgs; [
    vim
    git
    curl
    htop
    pciutils
    usbutils
  ];

  # Generations / rollback path (REQ-UPDATES)
  boot.loader.systemd-boot.enable = lib.mkDefault true;
  boot.loader.efi.canTouchEfiVariables = lib.mkDefault true;
}
