{ config, lib, pkgs, ...}:
{
  programs.firefox.enable = true;
  nixpkgs.config.allowUnfree = true;
  programs.hyprland.enable = true;

   environment.systemPackages = with pkgs; [
    vim
    wget
    kitty
    git
    pavucontrol
    fastfetch
    quickshell
    wofi
    wl-clipboard
    gcc
    gdb
    clang-tools
    tuigreet
  ];

programs.nix-ld.enable = true;
 
nix.settings.experimental-features = [ "nix-command" "flakes" ];

fonts.packages = with pkgs; [
  nerd-fonts.jetbrains-mono
  ];
}
