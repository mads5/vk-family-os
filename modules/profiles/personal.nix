{ pkgs, ... }:
{
  # Personal (owner) profile — M2 workspace + M3 registry + M9 explore/dev
  imports = [
    ../experience/workspaces.nix
    ../capabilities/registry.nix
    ./explore.nix
  ];

  environment.systemPackages = with pkgs; [
    firefox
    git
    vim
  ];

  programs.zsh.enable = true;
}
