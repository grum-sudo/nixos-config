{ config, pkgs, ... }:

{
  virtualisation.oci-containers.containers.shoko = {
    image = "ghcr.io/shokoanime/server:latest";
    autoStart = true;
    ports = [
      "8111:8111"
    ];
    volumes = [
      "/var/lib/shoko:/home/shoko/.shoko"
      "/mnt/media/anime:/mnt/media/anime"
    ];
    environment = {
      TZ = "Europe/Istanbul";
    };
    extraOptions = [
      "--userns=keep-id"
      "--health-start-period=60s"
    ];
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/shoko 0755 1000 1000 -"
  ];

}
