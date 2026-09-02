{ config, pkgs, ... }:

{
  users.groups.transmission = {};
  users.users.transmission = {
    isSystemUser = true;
    group = "transmission";
    extraGroups = [ "media" ];
  };

  services.transmission = {
    enable = true;
    package = pkgs.transmission_4;

    home = "/var/lib/transmission";
    downloadDirPermissions = "775";

    settings = {
      rpc-bind-address = "0.0.0.0";
      rpc-enabled = true;
      rpc-whitelist-enabled = false;
      rpc-host-whitelist-enabled = false;

      download-dir = "/mnt/media/drive2/downloads";

      peer-port = 51413;
      encryption = 1;
      
      cache-size-mb = 32;
    };
  };

  systemd.services.transmission.serviceConfig = {
    MemoryHigh = "100M";
  };
}
