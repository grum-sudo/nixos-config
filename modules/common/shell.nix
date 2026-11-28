{ pkgs, ... }: {
  programs.bash = {
    enable = true;
    bashrcExtra = ''
      case $- in
        *i*) ;;
        *) return;;
      esac

      fastfetch
    '';
    sessionVariables = {
      OO_PS4_TOOLCHAIN = "/home/grum/ps4-stuff/sdk/OpenOrbis-PS4-Toolchain";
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
