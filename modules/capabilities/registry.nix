{ pkgs, lib, ... }:
let
  seedDir = ./seed;
  capPkg = pkgs.writeShellApplication {
    name = "sovereign-cap";
    runtimeInputs = [
      pkgs.python3
      pkgs.glib
    ];
    text = ''
      exec ${pkgs.python3}/bin/python3 ${./sovereign-cap.py} "$@"
    '';
  };
in
{
  environment.systemPackages = [ capPkg ];

  environment.etc."sovereign-home/capabilities/firefox.json".source = seedDir + "/firefox.json";
  environment.etc."sovereign-home/capabilities/dolphin.json".source = seedDir + "/dolphin.json";
  environment.etc."sovereign-home/capabilities/konsole.json".source = seedDir + "/konsole.json";
  environment.etc."sovereign-home/capabilities/sovereign-home.json".source =
    seedDir + "/sovereign-home.json";
}
