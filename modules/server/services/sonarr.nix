{ config, pkgs, ... }: {
  virtualisation.oci-containers.containers.sonarr = {
    image = "lscr.io/linuxserver/sonarr:latest";
    autoStart = true;

    environment = {
      PUID = "1000";
      PGID = "995";
      TZ = "Etc/UTC";
    };

    volumes = [
      "/mnt/fast/config/sonarr:/config"
      "/srv/media/downloads:/downloads"
      "/srv/media:/srv/media"
    ];

    ports = [
      "8989:8989"
    ];
  };

  systemd.services.podman-sonarr.serviceConfig = {
    MemoryHigh = "300M";
  };
}
