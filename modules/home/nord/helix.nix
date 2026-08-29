{ pkgs, inputs, ... }:

{
  programs.helix = {
    enable = true; 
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

    languages = {
      language = [
        {
          name = "nix";
          language-servers = [ "nixd" ];
        }
      ];

      language-server.nixd = {
        command = "nixd";
        config.nixd = {
          eval = { };
          options = {
            nixos = {
              expr = "(builtins.getFlake \"/home/grum/nixos-config\").nixosConfigurations.peak-nixos.options";
            };
          };
        };
      };
    };
  };
}
