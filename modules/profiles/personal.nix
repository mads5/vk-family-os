{ pkgs, ... }:
{
  # Personal (owner) profile — M2 workspace + M3 registry + M9 explore/dev + M12/M16
  imports = [
    ../experience/workspaces.nix
    ../experience/first-boot.nix
    ../capabilities/registry.nix
    ../services/tailscale-access.nix
    ../services/remote-desktop.nix
    ./explore.nix
  ];

  sovereign.firstBoot = {
    enable = true;
    edition = "personal";
    profile = "personal";
  };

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
