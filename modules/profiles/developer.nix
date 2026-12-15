{ pkgs, ... }:
{
  # REQ-DEV — lean software development tools (personal / explore)
  programs.direnv.enable = true;

  environment.systemPackages = with pkgs; [
    neovim
    gcc
    gnumake
    python3
    nodejs
    ripgrep
    fd
    jq
  ];
}
