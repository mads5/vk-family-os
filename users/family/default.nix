{ pkgs, ... }:
{
  # Disposable family lab account — NOT production credentials.
  # Password: "sovereign-dev" (same lab hash as owner). Rotate before real family use.
  users.users.family = {
    isNormalUser = true;
    description = "Sovereign Home Family (dev)";
    extraGroups = [
      "networkmanager"
      "video"
      "audio"
    ];
    # No wheel — ordinary family session; owner remains admin on personal machines.
    shell = pkgs.zsh;
    initialHashedPassword = "$6$XetmSxQcm2GxFppk$euZq4orijRbrT16fhmWMyljUwaW4v7FWYoz4qHUblt.95sU6M4eh5INTp4EEyuoP.RmgK3JjL5o9gylGFQR.E.";
  };

  programs.zsh.enable = true;
}
