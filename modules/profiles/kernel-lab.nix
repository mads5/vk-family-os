{ pkgs, ... }:
{
  # Kernel Lab profile (M5) — build tooling only. Production kernels stay unpatched (ADR-003).
  environment.systemPackages = with pkgs; [
    git
    gcc
    gnumake
    bc
    bison
    flex
    openssl
    openssl.dev
    elfutils
    ncurses
    pkg-config
    perl
    python3
    rsync
    cpio
    zlib
    zlib.dev
  ];

  programs.zsh.enable = true;

  # Explicit: do not override boot.kernelPackages here.
}
