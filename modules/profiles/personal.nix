{ pkgs, ... }:
{
  # Personal (owner) profile — M2 workspace layout + M3 capability registry
  imports = [
    ../experience/workspaces.nix
    ../capabilities/registry.nix
  ];

  environment.systemPackages = with pkgs; [
    firefox
    git
    vim
  ];

  programs.zsh.enable = true;
}
