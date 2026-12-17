{ pkgs, lib, ... }:
{
  # OrbStack NixOS LXC guest overlay for VK Family OS apps.
  # Keep /etc/nixos/{orbstack,incus}.nix — do not enable SDDM/Plasma DE here
  # (OrbStack is a container; use GUI app forwarding / orb run for apps).

  imports = [
    ../../modules/branding-identity.nix
    ../../modules/apps/flatpak-discover.nix
    ../../modules/apps/household-essentials.nix
    ../../modules/profiles/astronomy.nix
    ../../modules/profiles/developer.nix
    ../../modules/profiles/science.nix
    ../../modules/profiles/pkm.nix
    ../../modules/profiles/learning.nix
    ../../modules/profiles/ai.nix
    ../../modules/services/open-build-updates.nix
  ];

  networking.hostName = lib.mkForce "vk";

  # Permanent local AI (SPEC-M22) — same as personal/family desktops.
  sovereign.ai.enable = true;

  # Open-build updates (SPEC-M23): system mode only — never pull full #vm-dev into this LXC.
  # Pull Mac checkout changes, then: sudo vk-os-update  (or ./scripts/orb-vk-install.sh from host).
  sovereign.updates.enable = true;
  sovereign.updates.mode = "system";
  sovereign.updates.defaultAttr = "vm-dev";

  # Flatpak requires portals; full Plasma is not enabled in this LXC guest.
  xdg.portal.enable = true;
  xdg.portal.config.common.default = "gtk";
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  # Match flake channel for package names; OrbStack base may be newer.
  system.stateVersion = lib.mkDefault "26.11";

  # OrbStack sets users.mutableUsers = false, so chpasswd does NOT survive rebuilds.
  # Declare the disposable lab password here so every switch restores it (RDP + lock screen).
  # Password plaintext: vk-desktop — lab only; rotate before any real use.
  users.users.veerkalantri.hashedPassword = lib.mkForce "$6$Y8wBdGs135CKtsmL$PsJmsPoSzt6wmyaX.DBN/p8b3sfcoE3aYrnM2D8ICs5abHqnPc2lBTnMAT4xyFSuHB9Q23ua4ksfXz8hr5dX.1";

  # OrbStack has no built-in Linux GUI window — expose a desktop via RDP.
  services.xserver.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  # Lock screen was rejecting wiped passwords after every rebuild — keep session unlocked in lab.
  services.xserver.desktopManager.xfce.enableScreensaver = false;
  services.displayManager.defaultSession = "xfce";
  services.xrdp.enable = true;
  services.xrdp.defaultWindowManager = "xfce4-session";
  services.xrdp.openFirewall = true;
  # Softer remoting defaults — 32bpp + XFCE compositing causes RDP flicker.
  services.xrdp.extraConfDirCommands = ''
    substituteInPlace $out/xrdp.ini \
      --replace-fail "max_bpp=32" "max_bpp=24"
  '';
  networking.firewall.allowedTCPPorts = [ 3389 ];

  # Disable xfwm4 compositor for RDP (flicker). System XDG default + per-user seed.
  environment.etc."xdg/xfce4/xfconf/xfce-perchannel-xml/xfwm4.xml".text = ''
    <?xml version="1.0" encoding="UTF-8"?>
    <channel name="xfwm4" version="1.0">
      <property name="general" type="empty">
        <property name="use_compositing" type="bool" value="false"/>
      </property>
    </channel>
  '';
  # Hide screensaver autostart even if a package pulls it in.
  environment.etc."xdg/autostart/xfce4-screensaver.desktop".text = ''
    [Desktop Entry]
    Hidden=true
  '';

  system.activationScripts.vkOrbRdpUi = {
    text = ''
      for uhome in /home/*; do
        [ -d "$uhome" ] || continue
        conf="$uhome/.config/xfce4/xfconf/xfce-perchannel-xml"
        mkdir -p "$conf"
        cp -f /etc/xdg/xfce4/xfconf/xfce-perchannel-xml/xfwm4.xml "$conf/xfwm4.xml"
        chown -R --reference="$uhome" "$uhome/.config/xfce4" 2>/dev/null || true
      done
    '';
    deps = [ "users" ];
  };

  environment.systemPackages = with pkgs; [
    firefox
    libreoffice-fresh
    vscodium
    git
    vim
    curl
    htop
  ];

  environment.etc."sovereign-home/ORBSTACK.txt".text = ''
    VK OS — OrbStack guest (machine: vk)
    ====================================

    Product name: VK OS (private family OS).
    OrbStack does not show a Linux desktop by itself. Use Remote Desktop:

      Host:  vk.orb.local   (or the machine IPv4 from: orb info vk)
      Port:  3389
      User:  your Mac username on this machine
      Pass:  vk-desktop   (declarative lab password; survives rebuilds)
      App:   Microsoft Remote Desktop, or: freerdp /v:vk.orb.local /bpp:24

    RDP flicker: XFCE compositor is forced off for this guest (xfwm4).
    If an old session still flickers: disconnect RDP and reconnect.

    Why passwords "stopped working": OrbStack uses mutableUsers=false, so
    manual chpasswd was wiped on every nixos-rebuild / orb-vk-install.

    Local AI: Ollama on 127.0.0.1:11434 (SPEC-M22). See /etc/sovereign-home/ai-README.txt
    OpenClaw: optional upstream install on this desktop (docs/AI.md).

    Full Plasma ISO desktop remains QEMU/UTM (see docs/ENVIRONMENT.md).
  '';

  programs.zsh.enable = true;
}
