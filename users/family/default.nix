{ pkgs, ... }:
{
  # Disposable family lab account — NOT production credentials.
  # Plaintext password: secrets/lab-password or VK_LAB_PASSWORD (same as owner hash).
  users.users.family = {
    isNormalUser = true;
    description = "VK Family (lab)";
    extraGroups = [
      "networkmanager"
      "video"
      "audio"
    ];
    # No wheel — ordinary family session; owner remains admin on personal machines.
    shell = pkgs.zsh;
    initialHashedPassword = "$6$HJd2OmeWwDQMwv7N$AtW0PNSqr8MIUf..vdEdjZuoHeMox0QkhPJ160ZxckRNlk7GeFCX5h9D4NbbQQAA2mR3WP2aHDR82/vGW65Tf/";
  };

  programs.zsh.enable = true;
}
