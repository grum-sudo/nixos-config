{ config, pkgs, ... }: {
  virtualisation.oci-containers.containers.transmission = {
    image = "lscr.io/linuxserver/transmission:latest";
    autoStart = true;

    environment = {
      PUID = "1000";
      PGID = "1000";
      TZ = "Etc/UTC";
    };

    volumes = [
      "/containers/transmission/config:/config"
      "/srv/media/downloads:/srv/media/downloads"
    ];

    ports = [
      "9091:9091"
      "51413:51413"
      "51413:51413/udp"
    ];
  };
}
