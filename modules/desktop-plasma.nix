{ pkgs, ... }:
{
  imports = [
    ./branding.nix
    ./apps/flatpak-discover.nix
    ./apps/household-essentials.nix
  ];

  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # REQ-OFFICE / REQ-IDE — preinstalled via nixpkgs (ADR-009). Discover covers the rest.
  environment.systemPackages = with pkgs; [
    firefox
    libreoffice-fresh
    vscodium
    kdePackages.konsole
    kdePackages.dolphin
    kdePackages.spectacle
  ];

  # Printing enabled via apps/household-essentials.nix (REQ-PRINTING).
}
