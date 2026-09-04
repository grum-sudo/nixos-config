{ config, lib, pkgs, ...}:
{
  programs.firefox.enable = true;
  nixpkgs.config.allowUnfree = true;
  programs.dconf.enable = true; 
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true; 
  };

   environment.systemPackages = with pkgs; [
    wget
    mangohud
    kitty
    btop
    vlc
    ffmpeg
    git
    protonup-qt
    bubblewrap
    nixd
    zoxide
    headsetcontrol
    steamcmd
    piper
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
    wineWow64Packages.stable
    winetricks
    gnutls
    vulkan-loader
    tuigreet
    gdb
    clang-tools
];
    
  programs.gamescope = {
    enable = true;
    capSysNice = true;
  };

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

programs.nix-ld.enable = true;
 
nix.settings.experimental-features = [ "nix-command" "flakes" ];

fonts.packages = with pkgs; [
  nerd-fonts.jetbrains-mono
  ];
}
