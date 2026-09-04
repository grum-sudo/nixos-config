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
    "/mnt/fast/config/jellyfin/config:/config"
    "/mnt/fast/config/jellyfin/data:/data"
    "/srv/media:/data/media"
  ];
    
    ports = [
      "8096:8096"
      "8920:8920"
      "7359:7359/udp"
    ];
  };
}
