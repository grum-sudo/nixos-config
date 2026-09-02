{ config, lib, pkgs, ... }:
{

  imports = [
    ./programs.nix
    ./boot.nix
    ./networking.nix
    ./users.nix
    ./services.nix
  ];
  
  time.timeZone = "Europe/Istanbul";
  system.stateVersion = "26.05";

  virtualisation.vmware.guest.enable = true;
  
 nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;
}
