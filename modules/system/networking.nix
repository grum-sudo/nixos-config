{ config, pkgs, ... }:
{
  networking.hostName = "peak-nixos";
  networking.networkmanager.enable = true;
}
