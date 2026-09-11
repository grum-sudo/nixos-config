{ config, pkgs, ... }:

{
  imports = [
    ./graphics.nix
    ./services.nix
    ./networking.nix
    ./boot.nix
    ./users.nix
    ./programs.nix   
  ];
    time.timeZone = "Europe/Istanbul";

    security.polkit.enable = true;

    nix.settings = {
    substituters = [
      "https://cache.nixos.org"
      "https://cachyos.cachix.org"
    ];
    trusted-public-keys = [
      "cachyos.cachix.org-1:8xLbdKq8d9v/Gef5A8X2L7L81d+LzM/R5p2v2f0vY3M="
    ];
  };
   
    environment.variables.TERMINAL = "kitty";

    virtualisation.libvirtd = {
      enable = true;
      allowedBridges = [ "br0" ];
      onBoot = "ignore";
      onShutdown = "shutdown";
      extraConfig = ''
        unix_sock_group = "libvirtd"
        unix_sock_rw_perms = "0770"
      '';
    };

    security.wrappers.bwrap = {
      setuid = true;
      owner = "root";
      group = "root";
      source = "${pkgs.bubblewrap}/bin/bwrap";
};
    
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

