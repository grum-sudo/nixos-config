{ config, lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [ pkgs.jdk21 helix fastfetch git btop zellij ];
}
