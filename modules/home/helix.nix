{ pkgs, inputs, ... }:

{
  programs.helix = {
    enable = true;
    package = inputs.helix.packages.${pkgs.system}.default;
    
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
