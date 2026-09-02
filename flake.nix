{
  description = "tuffest flake config ever by grum";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-hyprland.url = "github:NixOS/nixpkgs/fe6deff5fad4a42d0e08d2bab3f2d6c7c88f3fe5";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs@{ flake-parts, nixpkgs, nixpkgs-hyprland, home-manager, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];

      flake.nixosConfigurations = {
        peak-nixos = nixpkgs.lib.nixosSystem {
          modules = [
            ./hosts/desktop/configuration.nix

            ({ pkgs, ... }: {
              nixpkgs.hostPlatform = "x86_64-linux";
              nixpkgs.overlays = [
                (final: prev: {
                  hyprland = nixpkgs-hyprland.legacyPackages.${pkgs.stdenv.hostPlatform.system}.hyprland;
                })
              ];
            })

            home-manager.nixosModules.home-manager {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "bak";
              home-manager.extraSpecialArgs = {
                activeTheme = if (builtins.getEnv "THEME" != "") then builtins.getEnv "THEM" else "nord";
              };
              home-manager.users.grum = import ./hosts/desktop/home.nix;
            }
          ];
        };

        nixos-server = nixpkgs.lib.nixosSystem {
          modules = [
            ./hosts/server/configuration.nix

            ({ pkgs, ... }: {
              nixpkgs.hostPlatform = "x86_64-linux";
            })

            home-manager.nixosModules.home-manager {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "bak";
              home-manager.users.grum = import ./hosts/server/home.nix;
            }
          ];
        };
      };

      perSystem = { config, pkgs, ... }: {
        devShells.default = pkgs.mkShell {
          packages = [ pkgs.git pkgs.sops ];
        };
      };
    };
}
