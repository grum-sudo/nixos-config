{ activeTheme, ... }: {
  imports = [
    ./common/ssh.nix
    ./common/git.nix
    ./nord/tmux.nix
    ./nord/quickshell/default.nix
    ./common/shell.nix
    ./nord/fastfetch/default.nix
    ./nord/kitty.nix
    ./nord/helix.nix
    ./nord/wofi.nix
    ./nord/hypr/default.nix
    ./nord/starship.nix
  ];
}

  
