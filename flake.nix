{
  description = "tuffest flake config ever by grum";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-hyprland.url = "github:NixOS/nixpkgs/fe6deff5fad4a42d0e08d2bab3f2d6c7c88f3fe5";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    flake-parts.url = "github:hercules-ci/flake-parts";
    cachyos-nix.url = "github:xddxdd/nix-cachyos-kernel";
    cachyos-nix.inputs.nixpkgs.follows = "nixpkgs";
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ flake-parts, nixpkgs, nixpkgs-hyprland, home-manager, cachyos-nix, sops-nix, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];

      flake.nixosConfigurations = {
        peak-nixos = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/desktop/configuration.nix
            home-manager.nixosModules.home-manager

            ({ pkgs, ... }: {
              nixpkgs.hostPlatform = "x86_64-linux";

              nixpkgs.overlays = [
                cachyos-nix.overlays.default
                (final: prev: {
                  hyprland = nixpkgs-hyprland.legacyPackages.${pkgs.stdenv.hostPlatform.system}.hyprland;
                })
              ];

              boot.kernelPackages = pkgs.linuxPackagesFor cachyos-nix.packages.${pkgs.stdenv.hostPlatform.system}.linux-cachyos-bore-lto-x86_64-v3;

              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "bak";
              home-manager.extraSpecialArgs = {
                activeTheme = if (builtins.getEnv "THEME" != "") then builtins.getEnv "THEME" else "nord";
              };
              home-manager.users.grum = import ./hosts/desktop/home.nix;
            })
          ];
        };

        nixos-server = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            sops-nix.nixosModules.sops
            ./hosts/server/configuration.nix
            home-manager.nixosModules.home-manager

            ({ pkgs, ... }: {
              nixpkgs.hostPlatform = "x86_64-linux";

              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "bak";
              home-manager.users.grum = import ./hosts/server/home.nix;
            })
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
