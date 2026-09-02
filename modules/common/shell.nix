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
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-config/#$(hostname)";
      nc = "hx ~/nixos-config/";
      cd = "z";
    };
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
  }; 
}
