{ config, pkgs, ... }: {
  virtualisation.oci-containers.containers.flaresolverr = {
    image = "ghcr.io/flaresolverr/flaresolverr:latest";
    autoStart = true;

    environment = {
      TZ = "Etc/UTC";
      LOG_LEVEL = "info";
    };

    ports = [
      "8191:8191"
    ];
  };
}
