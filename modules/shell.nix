# modules/shell.nix
{ pkgs, ... }: {
  programs.bash = {
    enable = true;
    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake /home/grum/nixos-config/#peak-nixos";
      nc = "sudoedit ~/nixos-config/configuration.nix";
    };
  };
}
