{ config, pkgs, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        addKeysToAgent = "yes";
        serverAliveInterval = 60;
        compression = true;
      };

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
  };
}
