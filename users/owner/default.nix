{ pkgs, ... }:
{
  # Dev-only disposable VM account. NOT for family deployment.
  # Password: "sovereign-dev" — change before any non-lab use.
  # Hash generated for initial bootstrap; rotate via local secrets later.
  users.users.owner = {
    isNormalUser = true;
    description = "Sovereign Home Owner (dev)";
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
    shell = pkgs.zsh;
    # openssl passwd -6 sovereign-dev  (lab only — not for family)
    initialHashedPassword = "$6$XetmSxQcm2GxFppk$euZq4orijRbrT16fhmWMyljUwaW4v7FWYoz4qHUblt.95sU6M4eh5INTp4EEyuoP.RmgK3JjL5o9gylGFQR.E.";
  };

  security.sudo.wheelNeedsPassword = true;
}
