{ config, lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [ pkgs.jdk21 helix fastfetch git tree sops age ssh-to-age btop zellij ];
}
