{ pkgs, ... }:
{
  # Personal (owner) profile — M2 workspace + M3 registry + M9 explore/dev + M12/M16
  imports = [
    ../experience/workspaces.nix
    ../experience/first-boot.nix
    ../capabilities/registry.nix
    ../services/tailscale-access.nix
    ../services/remote-desktop.nix
    ../services/open-build-updates.nix
    ./explore.nix
    ./ai.nix
  ];

  sovereign.firstBoot = {
    enable = true;
    edition = "personal";
    profile = "personal";
  };

  # Permanent local AI on every personal desktop (SPEC-M22 / ADR-007 amended).
  sovereign.ai.enable = true;

  # Open-build updates from github:mads5/vk-family-os main (SPEC-M23).
  sovereign.updates.enable = true;
  sovereign.updates.defaultAttr = "vm-dev";

  # Desktop Tailscale optional — owner enrolls out-of-band (M14).
  sovereign.tailscale.enable = true;

  # Remote desktop available via sovereign.remoteDesktop.enable (default off; see #vm-dev-rdp).

  environment.systemPackages = with pkgs; [
    firefox
    git
    vim
  ];

  programs.zsh.enable = true;
}
