{ pkgs, ... }: {

  imports = [
    ./modules/home/default.nix
  ];

  home.username = "grum";
  home.homeDirectory = "/home/grum";
  home.stateVersion = "24.11";
}
