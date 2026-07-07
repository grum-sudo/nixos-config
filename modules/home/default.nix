{ activeTheme, ... }: {
  imports = [
    ./common/git.nix
    ./${activeTheme}/tmux.nix
    ./${activeTheme}/quickshell/default.nix
    ./common/shell.nix
    ./${activeTheme}/fastfetch/default.nix
    ./${activeTheme}/kitty.nix
    ./${activeTheme}/helix.nix
    ./${activeTheme}/wofi.nix
    ./${activeTheme}/hypr/default.nix
    ./${activeTheme}/starship.nix
  ];
}

  
