{ config, pkgs, ... }: {
  virtualisation.oci-containers.containers.minecraft = {
    image = "docker.io/itzg/minecraft-server:latest";
    autoStart = true;

    environment = {
      EULA = "TRUE";
      VERSION = "1.21.11";
      TYPE = "PAPER";
      ONLINE_MODE = "FALSE";
      OVERRIDE_SERVER_PROPERTIES = "TRUE";
    };

    volumes = [
      "/var/lib/minecraft:/data"
    ];

    ports = [
      "25565:25565"
    ];
  };
}
