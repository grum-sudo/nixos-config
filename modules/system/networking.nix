{ config, pkgs, ... }:
{
  networking.hostname = "peak-nixos";
  networking.networkmanager.enable = true;
}
