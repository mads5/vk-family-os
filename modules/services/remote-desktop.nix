{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.sovereign.remoteDesktop;
in
{
  options.sovereign.remoteDesktop = {
    enable = lib.mkEnableOption "Secure remote desktop access helpers (M16)";

    backend = lib.mkOption {
      type = lib.types.enum [
        "xrdp"
        "krdp-attended"
      ];
      default = "xrdp";
      description = "xrdp = unattended-capable Plasma X11; krdp-attended = Wayland package + docs only.";
    };

    openFirewall = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Open RDP on all interfaces. Prefer Tailscale-only (keep false).";
    };
  };

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      {
        environment.etc."sovereign-home/REMOTE-DESKTOP.txt".text = ''
          Sovereign Home — remote desktop (M16)

          Backend: ${cfg.backend}
          Firewall open locally: ${if cfg.openFirewall then "yes" else "no (prefer Tailscale)"}

          Recommended: enroll Tailscale first, then connect via 100.x only.
          Do not expose RDP to the public Internet.

          XRDP:
            freerdp /v:<host> /u:owner
            Window manager: startplasma-x11

          KRdp (Wayland, attended):
            Plasma → System Settings → Remote Desktop
            systemctl --user enable --now app-org.kde.krdpserver.service

          Rotate disposable lab passwords before family use.
        '';
      }

      (lib.mkIf (cfg.backend == "xrdp") {
        services.xserver.enable = true;
        services.xrdp = {
          enable = true;
          defaultWindowManager = "startplasma-x11";
          openFirewall = cfg.openFirewall;
        };
        environment.systemPackages = [ pkgs.freerdp ];
      })

      (lib.mkIf (cfg.backend == "krdp-attended") {
        environment.systemPackages = [
          pkgs.kdePackages.krdp
          pkgs.freerdp
        ];
      })
    ]
  );
}
