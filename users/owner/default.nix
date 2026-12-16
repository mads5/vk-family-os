{ pkgs, ... }:
{
  # Dev-only disposable VM account. NOT for family deployment.
  # Plaintext lab password lives only in secrets/lab-password or VK_LAB_PASSWORD (gitignored).
  # Rotate hash + secrets before any real household use.
  users.users.owner = {
    isNormalUser = true;
    description = "VK Owner (lab)";
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];
    shell = pkgs.zsh;
    # Hash only — generate with: openssl passwd -6
    initialHashedPassword = "$6$HJd2OmeWwDQMwv7N$AtW0PNSqr8MIUf..vdEdjZuoHeMox0QkhPJ160ZxckRNlk7GeFCX5h9D4NbbQQAA2mR3WP2aHDR82/vGW65Tf/";
  };

  security.sudo.wheelNeedsPassword = true;
}
