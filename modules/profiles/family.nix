{ lib, ... }:
{
  # Family profile stub — M2 scaffolding only. Not imported by vm-dev yet.
  # Future: simplified favorites, help entry, no Lab/Kernel paths by default.
  environment.etc."sovereign-home/profile-family".text = lib.mkDefault ''
    sovereign-home-profile=family
    status=stub
    milestone=M2
  '';
}
