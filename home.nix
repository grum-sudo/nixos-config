{ pkgs, ... }: {

imports = [
    ./modules/home/common/git.nix
    ./modules/home/common/shell.nix
    ./modules/home/common/ssh.nix
    ./modules/home/nord/hypr/default.nix
    ./modules/home/nord/fastfetch/default.nix
    ./modules/home/nord/quickshell/default.nix
    ./modules/home/nord/kitty.nix
    ./modules/home/nord/wofi.nix
    ./modules/home/nord/starship.nix
    ./modules/home/nord/helix.nix
    ./modules/home/nord/tmux.nix
  ];

home.packages = with pkgs; [
	starship
];

  home.username = "grum";
  home.homeDirectory = "/home/grum";
  home.stateVersion = "24.11";
}
