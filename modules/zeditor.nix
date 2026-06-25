{ pkgs, ... }:

{
  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "toml" "rust" ];
    
    userSettings = {
      vim_mode = true;
      theme = {
        mode = "system";
        dark = "Nord";
        light = "Nord";
      };
    };
  };
}
