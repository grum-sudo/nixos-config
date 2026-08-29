{ config, lib, pkgs, ...}:
{
  programs.firefox.enable = true;
  nixpkgs.config.allowUnfree = true;
  programs.hyprland.enable = true;
  programs.dconf.enable = true; 

   environment.systemPackages = with pkgs; [
    wget
    kitty
    btop
    git
    steam
    kdePackages.dolphin
    solaar
    polkit_gnome
    pavucontrol
    virt-manager
    fastfetch
    element-desktop
    quickshell
    wofi
    wl-clipboard
    gcc
    lutris
    wineWowPackages.stable
    winetricks
    gnutls
    vulkan-loader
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
