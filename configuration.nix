{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "peak-nixos"; # Define your hostname.

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Istanbul";


  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

   services.printing.enable = true;

hardware.pulseaudio.enable = false;
security.rtkit.enable = true;
services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
};

hardware.enableRedistributableFirmware = true;

  services.libinput.enable = true;

 users.users.grum = {
   isNormalUser = true;
   extraGroups = [ "wheel" "input" "video" "networkmanager" "audio"  ];
   packages = with pkgs; [
     tree
   ];
 };

  programs.firefox.enable = true;
  nixpkgs.config.allowUnfree = true;
  programs.hyprland.enable = true;

   environment.systemPackages = with pkgs; [
    neovim
    wget
    kitty
    git
    pavucontrol
    fastfetch
    btop
    quickshell
    wofi
    hyprshot
    hyprpaper
    wl-clipboard
    gcc
    zed-editor
  ];

  hardware.graphics = {
  enable = true;
  enable32Bit = true;
  extraPackages = with pkgs; [
    intel-media-driver
    intel-vaapi-driver
    libvdpau-va-gl
    vulkan-loader   
  ];
};

programs.nix-ld.enable = true;
programs.nix-ld.libraries = with pkgs; [
  stdenv.cc.cc
  libsecret
  glib
  xorg.libX11
  xorg.libXcursor
  xorg.libXrandr
  xorg.libXi
  libxkbcommon
  wayland
];

nix.settings.experimental-features = [ "nix-command" "flakes" ];

fonts.packages = with pkgs; [
  nerd-fonts.jetbrains-mono
  ];

services.keyd = {
  enable = true;
  keyboards.default = {
    ids = [ "*" ];
    settings = {
      main = {
	capslock = "overload(control, esc)";
      };
    };
  };
};
  system.stateVersion = "26.05"; 
}
