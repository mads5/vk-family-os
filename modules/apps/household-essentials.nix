{ pkgs, ... }:
let
  # Avoid EOL Electron wrappers (jitsi-meet-electron). Open hosted Jitsi in Firefox.
  jitsiMeetDesktop = pkgs.makeDesktopItem {
    name = "vk-jitsi-meet";
    desktopName = "Jitsi Meet";
    comment = "Video calls via Jitsi in Firefox";
    exec = "${pkgs.firefox}/bin/firefox --new-window https://meet.jit.si/";
    icon = "video-telephony";
    categories = [
      "Network"
      "VideoConference"
    ];
  };
in
{
  # Household desktop essentials (M21+) — no games.
  # Shared by personal + family via desktop-plasma.

  services.printing.enable = true;
  services.printing.drivers = [ pkgs.gutenprint ];

  environment.systemPackages = with pkgs; [
    # Video
    vlc
    # Email + calendar + contacts (single familiar app)
    thunderbird
    # Plasma-native calendar / mail shell (complements Thunderbird)
    kdePackages.merkuro
    # Chat / messaging (Matrix) — also supports calls
    element-desktop
    # Video calls launcher (no EOL Electron package)
    jitsiMeetDesktop
    # Passwords
    keepassxc
    # Maps / navigation
    organicmaps
    # Webcam
    kdePackages.kamoso
    # Printer UI
    system-config-printer
  ];
}
