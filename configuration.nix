{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "peak-nixos";

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Istanbul";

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
  ];

  hardware.graphics = {
  enable = true;
  enable32Bit = true;
};

programs.nix-ld.enable = true;
 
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
