{ pkgs, lib, ... }:
{
  # OrbStack NixOS LXC guest overlay for VK Family OS apps.
  # Keep /etc/nixos/{orbstack,incus}.nix — do not enable SDDM/Plasma DE here
  # (OrbStack is a container; use GUI app forwarding / orb run for apps).

  imports = [
    ../../modules/branding-identity.nix
    ../../modules/apps/flatpak-discover.nix
    ../../modules/apps/household-essentials.nix
    ../../modules/profiles/astronomy.nix
    ../../modules/profiles/developer.nix
    ../../modules/profiles/science.nix
    ../../modules/profiles/pkm.nix
    ../../modules/profiles/learning.nix
    ../../modules/profiles/ai.nix
    ../../modules/services/open-build-updates.nix
  ];

  networking.hostName = lib.mkForce "vk";

  # Permanent local AI (SPEC-M22) — same as personal/family desktops.
  sovereign.ai.enable = true;

  # Open-build updates (SPEC-M23); OrbStack also re-runs orb-vk-install.sh from a checkout.
  sovereign.updates.enable = true;
  sovereign.updates.defaultAttr = "vm-dev";

  # Flatpak requires portals; full Plasma is not enabled in this LXC guest.
  xdg.portal.enable = true;
  xdg.portal.config.common.default = "gtk";
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  # Match flake channel for package names; OrbStack base may be newer.
  system.stateVersion = lib.mkDefault "26.11";

  # OrbStack has no built-in Linux GUI window — expose a desktop via RDP.
  services.xserver.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.displayManager.defaultSession = "xfce";
  services.xrdp.enable = true;
  services.xrdp.defaultWindowManager = "xfce4-session";
  services.xrdp.openFirewall = true;
  networking.firewall.allowedTCPPorts = [ 3389 ];

  environment.systemPackages = with pkgs; [
    firefox
    libreoffice-fresh
    vscodium
    git
    vim
    curl
    htop
  ];

  environment.etc."sovereign-home/ORBSTACK.txt".text = ''
    VK OS — OrbStack guest (machine: vk)
    ====================================

    Product name: VK OS (private family OS).
    OrbStack does not show a Linux desktop by itself. Use Remote Desktop:

      Host:  vk.orb.local   (or the machine IPv4 from: orb info vk)
      Port:  3389
      User:  your Mac username on this machine
      App:   Microsoft Remote Desktop, or: freerdp /v:vk.orb.local

    Local AI: Ollama on 127.0.0.1:11434 (SPEC-M22). See /etc/sovereign-home/ai-README.txt
    OpenClaw: optional upstream install on this desktop (docs/AI.md).

    Full Plasma ISO desktop remains QEMU/UTM (see docs/ENVIRONMENT.md).
  '';

  programs.zsh.enable = true;
}
