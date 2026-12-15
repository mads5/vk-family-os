{ pkgs, ... }:
{
  # REQ-SPACE — astronomy / sky exploration (upstream stellarium)
  environment.systemPackages = with pkgs; [
    stellarium
  ];
}
