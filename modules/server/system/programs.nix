{ config, lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [ helix fastfetch git btop zellij ];
}
