{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/server/system/default.nix
    ../../modules/server/services/default.nix
    ];
}
