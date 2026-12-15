{ pkgs, ... }:
{
  # REQ-LEARNING — spaced-repetition / study (owner profile; not family default)
  environment.systemPackages = with pkgs; [
    anki
  ];
}
