{ pkgs, lib, ... }:
{
  # Family profile — simple daily paths; no Lab/Kernel/Infrastructure.
  imports = [ ../experience/family-workspaces.nix ];

  environment.etc."sovereign-home/profile-family".text = ''
    sovereign-home-profile=family
    status=active
    milestone=M2
  '';

  environment.systemPackages = with pkgs; [
    firefox
    kdePackages.dolphin
    kdePackages.konsole
  ];

  programs.zsh.enable = true;
}
