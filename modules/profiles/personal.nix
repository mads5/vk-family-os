{ pkgs, ... }:
{
  # Personal (owner) profile — M1 minimal useful set
  environment.systemPackages = with pkgs; [
    firefox
    git
    vim
  ];

  programs.zsh.enable = true;
}
