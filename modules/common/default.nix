{config, pkgs, ...}:
{
  imports = [
    ./shell.nix
    ./ssh.nix
    ./helix.nix
    ./tmux.nix
    ./git.nix
  ];
}
