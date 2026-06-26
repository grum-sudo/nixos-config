{ config, lib, pkgs, ...}:
{
   users.users.grum = {
   isNormalUser = true;
   extraGroups = [ "wheel" "input" "video" "networkmanager" "audio"  ];
   packages = with pkgs; [
     tree
   ];
 };
}
