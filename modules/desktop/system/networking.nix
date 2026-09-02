{ config, pkgs, ... }:
{
  networking.hostName = "peak-nixos";
  networking.networkmanager.enable = true;

  networking.bridges.br0.interfaces = [ "enp4s0" ];

networking.interfaces.br0.ipv4.addresses = [ {
  address = "192.168.1.9";
  prefixLength = 24;
} ];

networking.defaultGateway = "192.168.1.1"; 
networking.nameservers = [ "1.1.1.1" "8.8.8.8" ];

networking.interfaces.enp4s0.useDHCP = false;

  networking.firewall.allowedUDPPorts = [ 41641 ];
}
