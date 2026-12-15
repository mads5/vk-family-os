{ pkgs, ... }:
{
  # REQ-SCIENCE — lightweight scientific helpers (not a full stack)
  environment.systemPackages = with pkgs; [
    gnuplot
    units
  ];
}
