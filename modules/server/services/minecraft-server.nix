{ config, pkgs, ... }: {
  virtualisation.oci-containers.containers.minecraft = {
    image = "docker.io/itzg/minecraft-server:latest";
    autoStart = true;
    environment = {
      EULA = "TRUE";
      VERSION = "1.21.1";
      TYPE = "NEOFORGE";
      MODPACK = "https://modrinth.com/modpack/better-mc-neoforge-bmc5";
      ONLINE_MODE = "FALSE";
      OVERRIDE_SERVER_PROPERTIES = "TRUE";
      MEMORY = "3.5G";
    };
    volumes = [
      "/var/lib/minecraft:/data"
    ];
    ports = [
      "25565:25565"
    ];
  };
}
