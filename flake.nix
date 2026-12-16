{
  description = "Sovereign Home — personalized family Linux OS (NixOS foundation)";

  inputs = {
    # Current stable as of 2026-12 (25.11 and 26.05 are at/near EOS).
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs =
    { self, nixpkgs }:
    let
      forSystems = nixpkgs.lib.genAttrs [
        "aarch64-linux"
        "x86_64-linux"
      ];
    in
    {
      nixosConfigurations.vm-dev = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-dev ];
        specialArgs = { inherit self; };
      };

      # Installed Personal edition (x86_64) — flake install target for M11A
      nixosConfigurations.vm-dev-x86_64 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [ ./machines/vm-dev-x86_64 ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-family = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-family ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-lab = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-lab ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-oslab = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-oslab ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-klab = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-klab ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-ai = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-ai ];
        specialArgs = { inherit self; };
      };

      # Persistent Sovereign Home Server (M13)
      nixosConfigurations.vm-server = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-server ];
        specialArgs = { inherit self; };
      };

      # Personal desktop with remote desktop enabled (M16 eval/smoke target)
      nixosConfigurations.vm-dev-rdp = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [
          ./machines/vm-dev
          (
            { lib, ... }:
            {
              sovereign.remoteDesktop.enable = lib.mkForce true;
              sovereign.remoteDesktop.backend = "xrdp";
              # Lab/smoke target only — product Personal default keeps firewall closed.
              sovereign.remoteDesktop.openFirewall = true;
            }
          )
        ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-dev-iso = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-dev-iso ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-lab-iso = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-lab-iso ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-oslab-iso = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-oslab-iso ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-klab-iso = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-klab-iso ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-ai-iso = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-ai-iso ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-dev-iso-x86_64 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [ ./machines/vm-dev-iso-x86_64 ];
        specialArgs = { inherit self; };
      };

      nixosConfigurations.vm-server-iso = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [ ./machines/vm-server-iso ];
        specialArgs = { inherit self; };
      };

      packages = {
        aarch64-linux = {
          vm-dev-toplevel = self.nixosConfigurations.vm-dev.config.system.build.toplevel;
          vm-family-toplevel = self.nixosConfigurations.vm-family.config.system.build.toplevel;
          vm-lab-toplevel = self.nixosConfigurations.vm-lab.config.system.build.toplevel;
          vm-oslab-toplevel = self.nixosConfigurations.vm-oslab.config.system.build.toplevel;
          vm-klab-toplevel = self.nixosConfigurations.vm-klab.config.system.build.toplevel;
          vm-ai-toplevel = self.nixosConfigurations.vm-ai.config.system.build.toplevel;
          vm-server-toplevel = self.nixosConfigurations.vm-server.config.system.build.toplevel;
          vm-dev-rdp-toplevel = self.nixosConfigurations.vm-dev-rdp.config.system.build.toplevel;
          vm-dev-iso = self.nixosConfigurations.vm-dev-iso.config.system.build.isoImage;
          vm-lab-iso = self.nixosConfigurations.vm-lab-iso.config.system.build.isoImage;
          vm-oslab-iso = self.nixosConfigurations.vm-oslab-iso.config.system.build.isoImage;
          vm-klab-iso = self.nixosConfigurations.vm-klab-iso.config.system.build.isoImage;
          vm-ai-iso = self.nixosConfigurations.vm-ai-iso.config.system.build.isoImage;
          vm-server-iso = self.nixosConfigurations.vm-server-iso.config.system.build.isoImage;
        };
        x86_64-linux = {
          vm-dev-iso = self.nixosConfigurations.vm-dev-iso-x86_64.config.system.build.isoImage;
          vm-dev-toplevel = self.nixosConfigurations.vm-dev-x86_64.config.system.build.toplevel;
        };
      };

      checks.aarch64-linux.vm-dev-eval = self.packages.aarch64-linux.vm-dev-toplevel;
      checks.aarch64-linux.vm-family-eval = self.packages.aarch64-linux.vm-family-toplevel;
      checks.x86_64-linux.vm-dev-eval = self.packages.x86_64-linux.vm-dev-toplevel;
      checks.aarch64-linux.vm-lab-eval = self.packages.aarch64-linux.vm-lab-toplevel;
      checks.aarch64-linux.vm-oslab-eval = self.packages.aarch64-linux.vm-oslab-toplevel;
      checks.aarch64-linux.vm-klab-eval = self.packages.aarch64-linux.vm-klab-toplevel;
      checks.aarch64-linux.vm-ai-eval = self.packages.aarch64-linux.vm-ai-toplevel;
      checks.aarch64-linux.vm-server-eval = self.packages.aarch64-linux.vm-server-toplevel;
      checks.aarch64-linux.vm-dev-rdp-eval = self.packages.aarch64-linux.vm-dev-rdp-toplevel;

      formatter = forSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        pkgs.nixfmt-rfc-style
      );
    };
}
