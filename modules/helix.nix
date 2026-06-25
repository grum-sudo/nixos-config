{ pkgs, ... }:

{
  # 1. Ensure Helix is installed via Home Manager
  programs.helix = {
    enable = true;
    
    # 2. Add your settings (this replaces your config.toml)
    settings = {
      theme = "nord";
      editor = {
        line-number = "relative";
        mouse = true;
        cursor-shape = {
          insert = "bar";
          normal = "block";
        };
      };
      # 3. Add your keybindings
      keys.normal = {
        "esc" = ["collapse_selection", "keep_primary_selection"];
        "space" = { w = ":w", q = ":q" };
      };
    };
  };
}
