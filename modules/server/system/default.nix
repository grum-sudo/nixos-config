{ config, lib, pkgs, ... }:
{

  imports = [
    ./programs.nix
    ./boot.nix
    ./networking.nix
    ./users.nix
    ./services.nix
  ];

  sops = {
    defaultSopsFile = ../../../secrets/server.yaml;
    defaultSopsFormat = "yaml";
    age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

    secrets."gluetun/env" = {
    };
  };
  
  time.timeZone = "Europe/Istanbul";
  system.stateVersion = "26.05";

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  virtualisation.vmware.guest.enable = true;
  
 nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;
}
