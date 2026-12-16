{ pkgs, ... }:
{
  imports = [ ./branding.nix ];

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

  environment.systemPackages = with pkgs; [
    firefox
    kdePackages.konsole
    kdePackages.dolphin
    kdePackages.spectacle
  ];

  # Printing optional later; keep M1 lean
  services.printing.enable = false;
}
