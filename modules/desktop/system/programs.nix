{ config, lib, pkgs, ...}:
{
  programs.firefox.enable = true;
  nixpkgs.config.allowUnfree = true;
  programs.dconf.enable = true; 
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  environment.systemPackages = with pkgs; [
    wget
    kitty
    gamemode
    obs-studio
    unrar
    motrix
    temurin-bin
    btop
    vlc
    ffmpeg
    pkgs.kdePackages.ark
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
    gnutls
    vulkan-loader
    tuigreet
    gdb
    clang-tools
];

programs.steam = {
  enable = true;
  extraPackages = [ pkgs.mangohud ];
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
