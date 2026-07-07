{ pkgs, inputs, ... }:

{
  programs.helix = {
    enable = true; 
    settings = {
      theme = "gruvbox";
      editor = {
        line-number = "relative";
        mouse = true;
        cursor-shape = {
          insert = "bar";
          normal = "block";
        };
      };
      keys.normal = {
        "esc" = [ "collapse_selection" "keep_primary_selection" ];
        "space" = { 
          w = ":w"; 
          q = ":q";
        };
       };
      };
   };
}
