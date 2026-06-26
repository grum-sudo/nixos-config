{ pkgs, ... }: {
  imports = [
    ./modules/home/shell.nix
    ./modules/home/git.nix
    ./modules/home/hypr/default.nix 
    ./modules/home/kitty.nix
    ./modules/home/fastfetch/default.nix
    ./modules/home/helix.nix
    ./modules/home/quickshell/default.nix
    ./modules/home/wofi.nix
  ];

  home.username = "grum";
  home.homeDirectory = "/home/grum";
  home.stateVersion = "24.11";
}
