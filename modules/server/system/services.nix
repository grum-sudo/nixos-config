{ pkgs, ... }:
{
   systemd.services.fix-media-permissions = {
    wantedBy = [ "multi-user.target" ];
    after = [ "mnt-media-drive2.mount" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.coreutils}/bin/chown -R transmission:media /srv/media/";
      ExecStartPost = "${pkgs.coreutils}/bin/chmod -R 2770 /srv/media/";
    };
  };

   environment.variables = {
    TMPDIR = "/mnt/fast/tmp";
    TMP    = "/mnt/fast/tmp";
    TEMP   = "/mnt/fast/tmp";
  };

  fileSystems."/tmp" = {
    device = "/mnt/fast/tmp";
    fsType = "none";
    options = [ "bind" ];
  };

  services.journald.extraConfig = ''
    Storage=volatile
    RuntimeMaxUse=32M
  '';

  
  systemd.services.sonarr.environment.TMPDIR = "/mnt/fast/tmp";
  systemd.services.radarr.environment.TMPDIR = "/mnt/fast/tmp";
  systemd.services.jellyfin.environment.TMPDIR = "/mnt/fast/tmp";
  systemd.services.prowlarr.environment.TMPDIR = "/mnt/fast/tmp";

  services.tailscale.enable = true;
  services.openssh = {
  enable = true;
  settings = {
    PasswordAuthentication = true;
    KbdInteractiveAuthentication = false;
  };
};
}
