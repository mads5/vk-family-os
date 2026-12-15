{
  description = "Sovereign Home — personalized family Linux OS (NixOS foundation)";

  inputs = {
    # Current stable as of 2026-12 (25.11 and 26.05 are at/near EOS).
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "aarch64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      nixosConfigurations.vm-dev = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [ ./machines/vm-dev ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-dev-iso = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [ ./machines/vm-dev-iso ];
        specialArgs = { inherit self; };
      };

      packages.${system} = {
        # System closure (config validation / build smoke)
        vm-dev-toplevel = self.nixosConfigurations.vm-dev.config.system.build.toplevel;
        # Bootable live/installer ISO (M1 artifact)
        vm-dev-iso = self.nixosConfigurations.vm-dev-iso.config.system.build.isoImage;
      };

      checks.${system}.vm-dev-eval = self.packages.${system}.vm-dev-toplevel;

      formatter.${system} = pkgs.nixfmt-rfc-style;
    };
}
