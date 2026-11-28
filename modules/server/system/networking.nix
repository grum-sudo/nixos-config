{ config, lib, pkgs, ... }:
{

  networking.hostName = "nixos-server";

  networking.networkmanager.enable = true;
  networking.useDHCP = false;
  networking.interfaces.enp1s0.ipv4.addresses = [{ address = "192.168.1.6"; prefixLength = 24; }];
  networking.interfaces.ens33.ipv4.addresses = [{ address = "192.168.1.6"; prefixLength = 24; }];
  networking.defaultGateway = "192.168.1.1";
  networking.nameservers = [ "1.1.1.1" "8.8.8.8" ];

  networking.firewall = {
    enable = true;
    trustedInterfaces = [ "tailscale0" ];
    allowedTCPPorts = [ 8096 8082 61208 8989 61209 2222 7878 9696 9091 5055 8191 80 51413 2049 111 8080 3000 ];
    allowedUDPPorts = [ 51413 2049 111 ];
  };
  
}
