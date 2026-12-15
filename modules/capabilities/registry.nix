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
  environment.etc."sovereign-home/capabilities/ollama.json".source = seedDir + "/ollama.json";
  environment.etc."sovereign-home/capabilities/stellarium.json".source = seedDir + "/stellarium.json";
  environment.etc."sovereign-home/capabilities/ghostwriter.json".source = seedDir + "/ghostwriter.json";
  environment.etc."sovereign-home/capabilities/anki.json".source = seedDir + "/anki.json";
}
