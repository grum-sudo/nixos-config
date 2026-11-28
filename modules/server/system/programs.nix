{ config, lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    pkgs.jdk21
    gcc
    dotnet-sdk
    helix
    distrobox
    python3
    fastfetch
    pkgs.lld
    git
    tree
    sops
    age
    ssh-to-age
    btop
    zellij
    llvmPackages.clang
    llvmPackages.lld
    gnumake
  ];
}
