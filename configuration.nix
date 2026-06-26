{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  fileSystems."/" = {
  device = "/dev/disk/by-uuid/b7d21375-bdd8-4a5f-962a-75572d0629c0";
  options = [ "noatime" ];
};

  networking.hostName = "peak-nixos";

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Istanbul";

   services.printing.enable = true;

services.pulseaudio.enable = false;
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
    tuigreet
  ];

programs.nix-ld.enable = true;
 
nix.settings.experimental-features = [ "nix-command" "flakes" ];

services.greetd = {
  enable = true;
  settings = {
    default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd /run/current-system/sw/bin/start-hyprland --theme 'border=#88C0D0;text=#D8DEE9;prompt=#88C0D0;time=#88C0D0;action=#D8DEE9;button=#4C566A'";
      user = "greeter";
    };
  };
};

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
