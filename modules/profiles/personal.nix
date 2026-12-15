{ pkgs, ... }:
{
  # Personal (owner) profile — M2 workspace layout + daily tools
  imports = [ ../experience/workspaces.nix ];

  environment.systemPackages = with pkgs; [
    firefox
    git
    vim
  ];

  programs.zsh.enable = true;
}
