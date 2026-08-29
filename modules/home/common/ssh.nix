{ config, pkgs, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    extraConfig = ''
      AddKeysToAgent yes
      ServerAliveInterval 60
    '';

    matchBlocks = {
      homelab = {
        hostname = "192.168.1.6";
        user = "grum";
        port = 22;
        identityFile = "~/.ssh/id_ed25519";
      };

      "codeberg.org" = {
        user = "git";
        identityFile = "~/.ssh/id_ed25519";
      };
    };

    settings = {
      "*" = {
        compression = true;
      };
    };
  };
}
