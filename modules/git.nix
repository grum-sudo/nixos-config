{ pkgs, ... }: {
  programs.git = {
    enable = true;
    
    # Your core identity
    userName = "grum-sudo";
    userEmail = "grum_@tuta.io";

    # Useful global settings
    extraConfig = {
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.editor = "nvim";
    };
  };
}
