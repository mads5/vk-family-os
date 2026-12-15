{ pkgs, ... }:
{
  # REQ-PKM — personal knowledge (markdown; Qt / Plasma-friendly)
  environment.systemPackages = with pkgs; [
    kdePackages.ghostwriter
  ];
}
