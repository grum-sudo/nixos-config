{ config, lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [ helix git btop zellij ];
}
