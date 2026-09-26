{ config, pkgs, ... }: {
  virtualisation.oci-containers.containers.jellyfin = {
    image = "lscr.io/linuxserver/jellyfin:latest";
    autoStart = true;

    environment = {
      PUID = "1000";
      PGID = "995";
      TZ = "Etc/UTC";
    };

  volumes = [
    "/var/lib/jellyfin/config:/config"
    "/var/lib/shoko:/home/shoko/.shoko"
    "/var/lib/jellyfin/data:/data"
    "/mnt/media/:/mnt/media/"
  ];
    
    ports = [
      "8096:8096"
      "8920:8920"
      "7359:7359/udp"
    ];
  };
}
