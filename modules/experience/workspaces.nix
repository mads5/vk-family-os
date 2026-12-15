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
  # Ensure home exists before tmpfiles populate workspaces
  users.users.owner.createHome = true;

  systemd.tmpfiles.rules = [
    "d /home/owner/SovereignHome 0755 owner users -"
  ]
  ++ map mkWorkspaceDir workspaceNames;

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
