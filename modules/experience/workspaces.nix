{ pkgs, lib, ... }:
let
  # Owner personal layout (constitution §16). Empty dirs only — no family data.
  workspaceNames = [
    "Daily"
    "Development"
    "Intelligence"
    "Explore"
    "Projects"
    "Lab"
    "Infrastructure"
  ];

  mkWorkspaceDir = name: "d /home/owner/SovereignHome/${name} 0755 owner users -";

  mkWorkspaceDesktop =
    name:
    pkgs.makeDesktopItem {
      name = "sovereign-workspace-${lib.toLower name}";
      desktopName = "Sovereign · ${name}";
      comment = "Open ~/SovereignHome/${name}";
      exec = "${lib.getExe pkgs.kdePackages.dolphin} /home/owner/SovereignHome/${name}";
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

  # Ensure home exists; activation also creates workspaces (tmpfiles may race before home).
  users.users.owner.createHome = true;

  sovereignHome.experience = {
    user = "owner";
    places = map (name: {
      title = "Sovereign · ${name}";
      path = "/home/owner/SovereignHome/${name}";
    }) workspaceNames;
    kickoffFavorites = [
      "sovereign-home-root.desktop"
      "firefox.desktop"
      "thunderbird.desktop"
      "libreoffice-startcenter.desktop"
      "vlc.desktop"
      "element-desktop.desktop"
      "codium.desktop"
      "org.kde.discover.desktop"
      "org.kde.dolphin.desktop"
      "org.kde.konsole.desktop"
      "sovereign-workspace-daily.desktop"
      "sovereign-workspace-development.desktop"
      "sovereign-workspace-explore.desktop"
      "sovereign-workspace-lab.desktop"
    ];
  };

  systemd.tmpfiles.rules = [
    "d /home/owner 0755 owner users -"
    "d /home/owner/SovereignHome 0755 owner users -"
  ]
  ++ map mkWorkspaceDir workspaceNames;

  system.activationScripts.sovereignWorkspaces = {
    deps = [ "users" ];
    text = ''
      mkdir -p /home/owner/SovereignHome/{Daily,Development,Intelligence,Explore,Projects,Lab,Infrastructure}
      chown -R owner:users /home/owner/SovereignHome
      chmod 755 /home/owner/SovereignHome
    '';
  };

  environment.systemPackages = [
    (pkgs.makeDesktopItem {
      name = "sovereign-home-root";
      desktopName = "Sovereign Home";
      comment = "Open personal SovereignHome workspace root";
      exec = "${lib.getExe pkgs.kdePackages.dolphin} /home/owner/SovereignHome";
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

  # Document category for menu browsers that honor Categories=
  environment.etc."xdg/menus/applications-merged/sovereign-home.menu".text = ''
    <!DOCTYPE Menu PUBLIC "-//freedesktop//DTD Menu 1.0//EN"
      "http://www.freedesktop.org/standards/menu-spec/1.0/menu.dtd">
    <Menu>
      <Name>Applications</Name>
      <Menu>
        <Name>SovereignHome</Name>
        <Directory>sovereign-home.directory</Directory>
        <Include>
          <Category>X-SovereignHome</Category>
        </Include>
      </Menu>
    </Menu>
  '';

  environment.etc."xdg/desktop-directories/sovereign-home.directory".text = ''
    [Desktop Entry]
    Type=Directory
    Name=Sovereign Home
    Icon=user-home
  '';
}
