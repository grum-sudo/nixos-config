{ config, pkgs, ... }:

{
  users.users.minecraft.shell = pkgs.bash;

  services.minecraft-server = {
    enable = true;
    eula = true;
    package = pkgs.papermc;
    openFirewall = true;
    declarative = true;
    serverProperties = {
      server-port = 25565;
      online-mode = false;
      white-list = false;
      motd = "paper minecraft server on nixos";
    };
  };

  systemd.services.minecraft-server.serviceConfig = {
    ExecStart = pkgs.lib.mkForce "${pkgs.tmux}/bin/tmux -S /var/lib/minecraft/tmux.sock new-session -s minecraft -d '${pkgs.papermc}/bin/minecraft-server'";
    ExecStop = pkgs.lib.mkForce "${pkgs.tmux}/bin/tmux -S /var/lib/minecraft/tmux.sock send-keys -t minecraft 'stop' ENTER";
    Type = "forking";
    WorkingDirectory = "/var/lib/minecraft";
    RestrictAddressFamilies = pkgs.lib.mkForce [ "AF_UNIX" "AF_INET" "AF_INET6" ];
    PrivateTmp = pkgs.lib.mkForce false;
  };
}
