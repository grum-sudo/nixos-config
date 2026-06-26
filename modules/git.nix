{ pkgs, ... }: {
  programs.git = {
    enable = true;

    settings = {
      user.name = "grum-sudo";
      user.email = "grum_@tuta.io";
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.editor = "nvim";
    };
  };
}
