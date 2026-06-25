{ pkgs, ... }:

{
  # Ensure the package is installed
  home.packages = [ pkgs.quickshell ];

  # Link your local file to the correct config location
  xdg.configFile."quickshell/shell.qml" = {
    source = ./modules/quickshell/shell.qml;
  };

  # Optional: Automatically start Quickshell with Hyprland
  wayland.windowManager.hyprland.settings = {
    exec-once = [ "quickshell" ];
  };
}
