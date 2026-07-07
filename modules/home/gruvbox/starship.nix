{ lib, ... }: {
  programs.starship = {
    enable = true;
    settings = {
      format = "[](gb0)[](bg:gb0 fg:gb4) [$username](bg:gb0 fg:gb4)[ $hostname](bg:gb0 fg:gb4)[](bg:gb1 fg:gb0)[$directory](bg:gb1 fg:gb4)[](bg:gb2 fg:gb1)[$git_branch$git_status$git_metrics](bg:gb2 fg:gb4)[](bg:gb3 fg:gb2)[$c$elixir$elm$golang$python$gradle$haskell$java$julia$nodejs$nim$rust$scala](bg:gb3 fg:gb4)[](fg:gb3)\n$status";
      scan_timeout = 50;
      command_timeout = 1000;
      add_newline = false;
      palette = "gruvbox";

      palettes.gruvbox = {
        gb0 = "#282828";
        gb1 = "#3c3836";
        gb2 = "#504945";
        gb3 = "#665c54";
        gb4 = "#ebdbb2";
        gb_red = "#cc241d";
        gb_green = "#98971a";
      };

      username = { format = "[$user]($style)"; style_user = "bg:gb0 fg:gb4"; show_always = true; };
      hostname = { format = "[$hostname]($style)"; style = "bg:gb0 fg:gb4"; };
      os = { disabled = true; }; # OS is now handled in the format string above

      directory = {
        truncation_length = 1;
        truncate_to_repo = true;
        format = "[ $path ]($style)";
        style = "bg:gb1 fg:gb4";
      };

      git_branch = {
        symbol = ""; # Nerd Font branch symbol
        format = "[ $symbol $branch ]($style)";
        style = "bg:gb2 fg:gb4";
      };

      git_status = {
        style = "bg:gb2 fg:gb4";
        format = "[$all_status$ahead_behind ]($style)";
      };

      git_metrics = {
        added_style = "bg:gb2 fg:gb_green";
        deleted_style = "bg:gb2 fg:gb_red";
        format = "[+$added ]($added_style)[-$deleted ]($deleted_style)";
      };

      status = {
        format = "[ $symbol ]($style)";
        symbol = "[](fg:gb_green)"; # Success symbol from Nerd Font
        not_found_symbol = "[󰍉](fg:gb_red)";
        disabled = false;
      };
    };
  };
} 
