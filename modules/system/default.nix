{ config, pkgs, ... }:

{
  imports = [
    ./services.nix
    ./networking.nix
    ./boot.nix
    ./users.nix
    ./programs.nix   
  ];
    time.timeZone = "Europe/Istanbul";

    security.rtkit.enable = true;

    system.stateVersion = "26.05"; 
}
