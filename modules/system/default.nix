{ config, pkgs, ... }:

{
  imports = [
    ./nvidia.nix
    ./services.nix
    ./networking.nix
    ./boot.nix
    ./users.nix
    ./programs.nix   
  ];
    time.timeZone = "Europe/Istanbul";

    security.rtkit.enable = true;

    i18n.defaultLocale = "en_US.UTF-8";

    i18n.extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };

    console.keyMap = "us"; 

    hardware.bluetooth.enable = true; 
    hardware.bluetooth.powerOnBoot = true;

    system.stateVersion = "26.05"; 
}
