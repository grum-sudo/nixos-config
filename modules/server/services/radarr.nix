{ config, pkgs, ... }: {
  virtualisation.oci-containers.containers.radarr = {
    image = "lscr.io/linuxserver/radarr:latest";
    autoStart = true;

    environment = {
      PUID = "1000";
      PGID = "995";
      TZ = "Etc/UTC";
    };

    volumes = [
      "/mnt/fast/config/radarr:/config"
      "/srv/media/downloads:/srv/media/downloads"
      "/srv/media:/srv/media"
    ];

    ports = [
      "7878:7878"
    ];
  };
}
