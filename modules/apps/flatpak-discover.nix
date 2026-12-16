{ pkgs, lib, ... }:
{
  # ADR-009: Flatpak + Flathub; Plasma Discover ships when Flatpak is enabled.
  # Do not enable services.packagekit — unsupported on NixOS and breaks Discover.
  services.flatpak.enable = true;

  # Plasma 6 enables xdg.portal; keep enable true for Flatpak sandboxing.
  # Do not override extraPortals — Plasma already provides the KDE portal.

  systemd.services.vk-flathub-remote = {
    description = "VK: ensure Flathub Flatpak remote exists";
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    path = [ pkgs.flatpak ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.flatpak}/bin/flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo";
    };
    unitConfig = {
      # Offline / first-boot without network: leave inactive; retry next boot.
      StartLimitIntervalSec = 0;
    };
  };

  environment.etc."sovereign-home/apps-README.txt".text = ''
    VK desktop apps (M21 / ADR-009)
    ===============================

    Preinstalled (Nix):
      Firefox, LibreOffice, VSCodium
      VLC, Thunderbird, Merkuro, Element
      Jitsi Meet (Firefox launcher — avoids EOL Electron)
      KeePassXC, Organic Maps (OMaps), Kamoso
      CUPS printing + system-config-printer

    App store: Plasma Discover → Flatpak (Flathub remote)
    Games are not preinstalled (install via Discover if wanted).

    Do not enable PackageKit for Discover on NixOS.
    System rebuilds remain via the flake; Flatpak apps are complementary.

    Local AI (Ollama) is enabled on desktop profiles (SPEC-M22). OpenClaw is optional upstream install — see docs/AI.md.
  '';
}
