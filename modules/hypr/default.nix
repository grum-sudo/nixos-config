{ pkgs, ... }: {
  home.packages = with pkgs; [
    hyprpaper
    hyprcursor
    hyprshot
  ];

  xdg.configFile."hypr/hyprland.conf" = {
    source = ./hyprland.conf;
    force = true;
  };

  xdg.configFile."hypr/hyprpaper.conf" = {
    source = ./hyprpaper.conf;
    force = true;
  };

  home.pointerCursor = {
    name = "Nordzy-cursors";
    package = pkgs.nordzy-cursor-theme;
    size = 24;
    gtk.enable = true;
  };
}
