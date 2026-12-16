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
  environment.etc."sovereign-home/capabilities/openclaw.json".source = seedDir + "/openclaw.json";
  environment.etc."sovereign-home/capabilities/stellarium.json".source = seedDir + "/stellarium.json";
  environment.etc."sovereign-home/capabilities/ghostwriter.json".source = seedDir + "/ghostwriter.json";
  environment.etc."sovereign-home/capabilities/anki.json".source = seedDir + "/anki.json";
  environment.etc."sovereign-home/capabilities/libreoffice.json".source = seedDir + "/libreoffice.json";
  environment.etc."sovereign-home/capabilities/vscodium.json".source = seedDir + "/vscodium.json";
  environment.etc."sovereign-home/capabilities/discover.json".source = seedDir + "/discover.json";
  environment.etc."sovereign-home/capabilities/thunderbird.json".source = seedDir + "/thunderbird.json";
  environment.etc."sovereign-home/capabilities/vlc.json".source = seedDir + "/vlc.json";
  environment.etc."sovereign-home/capabilities/element.json".source = seedDir + "/element.json";
  environment.etc."sovereign-home/capabilities/keepassxc.json".source = seedDir + "/keepassxc.json";
}
