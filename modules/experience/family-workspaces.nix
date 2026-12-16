{ pkgs, lib, ... }:
let
  # Family edition layout (constitution §16) — no Lab/Kernel/Infrastructure.
  workspaceNames = [
    "Files"
    "Photos"
    "Media"
    "Documents"
    "Learning"
    "Help"
  ];

  mkWorkspaceDir = name: "d /home/family/SovereignHome/${name} 0755 family users -";

  mkWorkspaceDesktop =
    name:
    pkgs.makeDesktopItem {
      name = "sovereign-family-${lib.toLower name}";
      desktopName = "Family · ${name}";
      comment = "Open ~/SovereignHome/${name}";
      exec = "${lib.getExe pkgs.kdePackages.dolphin} /home/family/SovereignHome/${name}";
      icon = "folder";
      categories = [
        "X-SovereignHome"
        "System"
        "FileManager"
      ];
      startupNotify = true;
    };
in
{
  imports = [ ./dolphin-places.nix ];

  users.users.family.createHome = true;

  systemd.tmpfiles.rules = [
    "d /home/family 0755 family users -"
    "d /home/family/SovereignHome 0755 family users -"
  ]
  ++ map mkWorkspaceDir workspaceNames;

  system.activationScripts.sovereignFamilyWorkspaces = {
    deps = [ "users" ];
    text = ''
      mkdir -p /home/family/SovereignHome/{Files,Photos,Media,Documents,Learning,Help}
      chown -R family:users /home/family/SovereignHome
      chmod 755 /home/family/SovereignHome
    '';
  };

  environment.systemPackages = [
    (pkgs.makeDesktopItem {
      name = "sovereign-family-home";
      desktopName = "Family Home";
      comment = "Open family SovereignHome root";
      exec = "${lib.getExe pkgs.kdePackages.dolphin} /home/family/SovereignHome";
      icon = "user-home";
      categories = [
        "X-SovereignHome"
        "System"
        "FileManager"
      ];
      startupNotify = true;
    })
  ]
  ++ map mkWorkspaceDesktop workspaceNames;

  sovereignHome.experience = {
    user = "family";
    places = map (name: {
      title = "Family · ${name}";
      path = "/home/family/SovereignHome/${name}";
    }) workspaceNames;
    kickoffFavorites = [
      "sovereign-family-home.desktop"
      "firefox.desktop"
      "thunderbird.desktop"
      "libreoffice-startcenter.desktop"
      "vlc.desktop"
      "element-desktop.desktop"
      "org.keepassxc.KeePassXC.desktop"
      "org.kde.discover.desktop"
      "org.kde.dolphin.desktop"
      "org.kde.gwenview.desktop"
      "org.kde.elisa.desktop"
      "org.kde.okular.desktop"
      "sovereign-family-guide.desktop"
      "sovereign-family-help.desktop"
    ];
  };
}
