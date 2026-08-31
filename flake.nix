{
  description = "tuffest flake config ever by grum";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-hyprland.url = "github:NixOS/nixpkgs/0c39f3b5a9a234421d4ad43ab9c7cf64840172d0";
    nixpkgs-bubblewrap.url = "github:NixOS/nixpkgs/01fbdeef22b76df85ea168fbfe1bfd9e63681b30";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, nixpkgs-hyprland, nixpkgs-bubblewrap, home-manager, ... }: {
    nixosConfigurations.peak-nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        
        ({ pkgs, ... }: {
          nixpkgs.overlays = [
            (final: prev: {
              hyprland = nixpkgs-hyprland.legacyPackages.${pkgs.system}.hyprland;
              bubblewrap = nixpkgs-bubblewrap.legacyPackages.${pkgs.system}.bubblewrap;
            })
          ];
        })

        home-manager.nixosModules.home-manager {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "bak";
          home-manager.extraSpecialArgs = {
            activeTheme = if (builtins.getEnv "THEME" != "") then builtins.getEnv "THEME" else "nord";
          };
          home-manager.users.grum = import ./home.nix;
        }
      ];
    };
  };
}
