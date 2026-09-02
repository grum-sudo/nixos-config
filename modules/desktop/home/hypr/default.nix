{ pkgs, ... }: {

    imports = [
      ./hyprland.nix
  ];

  home.packages = with pkgs; [
    hyprpaper
    hyprcursor
    hyprshot
  ];

  xdg.configFile."hypr/hyprpaper.conf" = {
    source = ./hyprpaper.conf;
    force = true;
  };

  home.pointerCursor = {
    enable = true;
    name = "Nordzy-cursors";
    package = pkgs.nordzy-cursor-theme;
    size = 24;
    gtk.enable = true;
  };
}
