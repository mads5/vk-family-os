{ lib, ... }:
{
  # Sovereign Home Server edition (M13) — headless persistent home services.
  # Distinct from disposable lab ISO: data root under /var/lib/sovereign-home/server.
  imports = [
    ../services/lab-infra.nix
    ../services/family-cloud.nix
    ../services/tailscale-access.nix
    ../experience/first-boot.nix
  ];

  sovereign.lab = {
    enable = true;
    dataRoot = "/var/lib/sovereign-home/server";
    enableTailscale = false; # use sovereign.tailscale module instead
    enableDemo = true;
  };

  sovereign.familyCloud.enable = true;
  sovereign.tailscale.enable = true;

  sovereign.firstBoot = {
    enable = true;
    edition = "server";
    profile = "server";
  };

  # Headless: no Plasma on server edition.
  services.openssh.enable = lib.mkDefault true;
}
