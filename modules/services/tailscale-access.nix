{
  config,
  lib,
  ...
}:
let
  cfg = config.sovereign.tailscale;
in
{
  options.sovereign.tailscale = {
    enable = lib.mkEnableOption "Tailscale client for private multi-device access (M14)";

    authKeyFile = lib.mkOption {
      type = lib.types.nullOr lib.types.path;
      default = null;
      description = ''
        Optional path to a Tailscale auth key (never commit keys).
        When null, `tailscaled` runs but enrollment requires interactive `tailscale up`.
      '';
    };

    extraUpFlags = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ "--ssh" ];
      description = "Flags passed to `tailscale up` when authKeyFile is set.";
    };
  };

  config = lib.mkIf cfg.enable {
    services.tailscale = {
      enable = true;
      authKeyFile = cfg.authKeyFile;
      extraUpFlags = cfg.extraUpFlags;
    };

    environment.etc."sovereign-home/TAILSCALE.txt".text = ''
      Sovereign Home — Tailscale (M14)

      Client is enabled. Authenticated connectivity is NOT automatic without an auth key
      or interactive login (no secrets in git).

      Enroll (owner, on the machine):
        sudo tailscale up --ssh

      Verify:
        tailscale status
        tailscale ip -4

      Independent-device access (M14/M15): install Tailscale on phone/laptop, join same
      tailnet, then open http://<magicdns-or-100.x.y.z>:8080 (Nextcloud), :2283 (Immich),
      :8096 (Jellyfin). Prefer MagicDNS hostnames.

      Revoke: remove device in Tailscale admin console.

      Auth verification status remains BLOCKED until a human completes enrollment and
      an independent client reaches services — see docs/CONNECTIVITY.md.
    '';
  };
}
