{ pkgs, ... }: {
  imports = [
    ../../modules/common/default.nix
    ../../modules/desktop/home/default.nix
 ];

  home.packages = with pkgs; [
    starship
  ];

  home.username = "grum";
  home.homeDirectory = "/home/grum";
  home.stateVersion = "24.11";
}
