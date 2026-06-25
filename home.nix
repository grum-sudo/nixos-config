{ pkgs, ... }: {
  imports = [
    ./modules/shell.nix
    ./modules/git.nix
    ./modules/hypr/default.nix 
    ./modules/kitty.nix
    ./modules/fastfetch/default.nix
    ./modules/zeditor.nix
  ];

  home.username = "grum";
  home.homeDirectory = "/home/grum";
  home.stateVersion = "24.11";
}
