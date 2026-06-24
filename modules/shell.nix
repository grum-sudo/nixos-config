{ pkgs, ... }: {
  programs.bash = {
    enable = true;
    bashrcExtra = ''
    fastfetch
    '';
    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake /home/grum/nixos-config/#peak-nixos";
      nc = "sudoedit ~/nixos-config/configuration.nix";
    };
  };

  programs.oh-my-posh = {
    enable = true;
    useTheme = "nordtron";
  };
}
