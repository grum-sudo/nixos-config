{config, pkgs, ...}:
{
  imports = [
    ./shell.nix
    ./ssh.nix
    ./helix.nix
    ./tmux.nix
    ./git.nix
  ];

  nix = {
    settings = {
      trusted-users = [ "root" "@wheel" ];
      auto-optimise-store = true;
    };
    gc = {
      automatic = true;
      dates = "weekly"; 
      options = "--delete-older-than 7d"; 
  };
};
 
home.packages = [
    pkgs.trash-cli
  ];

  systemd.user.services.trash-auto-clean = {
    Unit = {
      Description = "delete trash";
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${pkgs.trash-cli}/bin/trash-empty 7";
    };
  };

  systemd.user.timers.trash-auto-clean = {
    Unit = {
      Description = "delete trash every week";
    };
    Timer = {
      OnCalendar = "weekly";
      Persistent = true;
    };
    Install = {
      WantedBy = [ "timers.target" ];
    };
  };

}
