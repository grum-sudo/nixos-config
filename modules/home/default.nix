{ pkgs, ... }: {

  imports = [
    ./nord/git.nix
    ./nord/tmux.nix
    ./nord/quickshell/default.nix
    ./nord/shell.nix
    ./nord/fastfetch/default.nix
    ./nord/kitty.nix
    ./nord/helix.nix
    ./nord/wofi.nix
    ./nord/hypr/default.nix
    ./nord/starship.nix
  ];
}

  
