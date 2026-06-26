{ pkgs, ... }: {
  programs.bash = {
    enable = true;
    bashrcExtra = ''
      fastfetch
    '';
    sessionVariables = {
      EDITOR = "hx";
      VISUAL = "hx";
    };
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake /home/grum/nixos-config/#peak-nixos";
      nc = "hx ~/nixos-config/";
      cd = "z";
    };
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
  };

  programs.oh-my-posh = {
    enable = true;
    useTheme = "nordtron";
  };
}
