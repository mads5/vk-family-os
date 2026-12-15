{ pkgs, ... }:
{
  # Open Source Lab profile (M4) — evaluation tools only; not personal/family.
  environment.systemPackages = with pkgs; [
    git
    curl
    jq
    ripgrep
    fd
    tree
    python3
  ];

  programs.zsh.enable = true;
}
