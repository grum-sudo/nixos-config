{ config, pkgs, ... }:

{
imports = [
    ../../modules/common/default.nix
  ];
  
  home.username = "grum";
  home.homeDirectory = "/home/grum";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
