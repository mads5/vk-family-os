{ pkgs, lib, ... }:
{
  # Family profile — M2 layout + M10 family-ready viewers / help / rollback retention
  imports = [
    ../experience/family-workspaces.nix
    ../experience/family-help.nix
    ../experience/first-boot.nix
    ../services/tailscale-access.nix
    ../services/open-build-updates.nix
    ./ai.nix
  ];

  sovereign.firstBoot = {
    enable = true;
    edition = "family";
    profile = "family";
  };

  # Permanent local AI on every family desktop (SPEC-M22 / ADR-007 amended).
  sovereign.ai.enable = true;

  # Update helper for trusted tech; auto-upgrade stays off (REQ-OWNER-AWAY).
  sovereign.updates.enable = true;
  sovereign.updates.defaultAttr = "vm-family";

  sovereign.tailscale.enable = true;

  environment.etc."sovereign-home/profile-family".text = ''
    sovereign-home-profile=family
    status=active
    milestone=M10
  '';

  # Keep several boot entries so a trusted tech can roll back while owner is away.
  boot.loader.systemd-boot.configurationLimit = lib.mkDefault 8;
  boot.loader.grub.configurationLimit = lib.mkDefault 8;

  # Explicit: no unattended flake upgrades while owner is away (REQ-OWNER-AWAY).
  system.autoUpgrade.enable = lib.mkDefault false;

  environment.systemPackages = with pkgs; [
    firefox
    kdePackages.dolphin
    kdePackages.gwenview
    kdePackages.elisa
    kdePackages.okular
    kdePackages.kate
    # Konsole available for trusted tech; not a Kickoff favorite (see family-workspaces).
    kdePackages.konsole
  ];

  programs.zsh.enable = true;
}
