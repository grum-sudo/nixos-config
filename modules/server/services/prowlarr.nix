{ config, pkgs, ... }: {
  virtualisation.oci-containers.containers.prowlarr = {
    image = "lscr.io/linuxserver/prowlarr:latest";
    autoStart = true;

    environment = {
      PUID = "1000";
      PGID = "995";
      TZ = "Etc/UTC";
    };

    volumes = [
      "/mnt/fast/config/prowlarr:/config"
    ];

    ports = [
      "9696:9696"
    ];
  };

  systemd.services.podman-prowlarr.serviceConfig = {
    MemoryHigh = "300M";
  };
}
