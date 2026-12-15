{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.sovereignHome.experience;
  mkBookmark =
    b: ''
      <bookmark href="file://${b.path}">
        <title>${b.title}</title>
        <info>
          <metadata owner="http://www.kde.org">
            <isSystemItem>false</isSystemItem>
          </metadata>
        </info>
      </bookmark>
    '';
  placesFile = pkgs.writeText "user-places.xbel" ''
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE xbel>
    <xbel xmlns:bookmark="http://www.freedesktop.org/standards/desktop-bookmarks" xmlns:mime="http://www.freedesktop.org/standards/shared-mime-info" xmlns:kdepriv="http://www.kde.org/kdepriv">
    ${lib.concatMapStrings mkBookmark cfg.places}
    </xbel>
  '';
  favoritesCsv = lib.concatStringsSep "," (
    map (id: "applications:${id}") cfg.kickoffFavorites
  );
  favoritesFile = pkgs.writeText "kactivitymanagerd-statsrc" ''
    [PlasmaFavorites_org_kde_plasma_kickoff_application_favorites]
    ordering=${favoritesCsv}
  '';
in
{
  options.sovereignHome.experience = {
    user = lib.mkOption {
      type = lib.types.str;
      default = "owner";
      description = "Unix user receiving Places / Kickoff seeds";
    };
    places = lib.mkOption {
      type = lib.types.listOf (
        lib.types.submodule {
          options = {
            title = lib.mkOption { type = lib.types.str; };
            path = lib.mkOption { type = lib.types.str; };
          };
        }
      );
      default = [ ];
      description = "Dolphin Places bookmarks (user-places.xbel)";
    };
    kickoffFavorites = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Desktop file ids (e.g. firefox.desktop) for Kickoff favorites seed";
    };
  };

  config = lib.mkIf (cfg.places != [ ] || cfg.kickoffFavorites != [ ]) {
    system.activationScripts.sovereignDesktopPlaces = {
      deps = [ "users" ];
      text = ''
        u=${lib.escapeShellArg cfg.user}
        home="/home/$u"
        # createHome may race; ensure tree exists before seeding Places/Kickoff
        mkdir -p "$home/.local/share" "$home/.config"
        ${lib.optionalString (cfg.places != [ ]) ''
          cp ${placesFile} "$home/.local/share/user-places.xbel"
        ''}
        ${lib.optionalString (cfg.kickoffFavorites != [ ]) ''
          cp ${favoritesFile} "$home/.config/kactivitymanagerd-statsrc"
        ''}
        if id "$u" >/dev/null 2>&1; then
          chown -R "$u":users "$home" || chown -R "$u:users" "$home/.local" "$home/.config" || true
        fi
      '';
    };
  };
}
