{
  description = "tuffest flake config ever by grum";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations.peak-nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      # Note: If you don't use 'inputs' in your modules anymore, 
      # you can remove specialArgs entirely.
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.grum = import ./home.nix;
        }
      ];
    };
  };
}
