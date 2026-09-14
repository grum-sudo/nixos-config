{ config, pkgs, ... }:

{
  virtualisation.oci-containers = {
    backend = "podman";

    containers = {
      gluetun = {
        image = "docker.io/qmcgaw/gluetun:latest";
        autoStart = true;

        capabilities = {
          NET_ADMIN = true;
          NET_RAW = true;
        };

        ports = [
          "8000:8000/tcp"
          "9091:9091/tcp"
          "51413:51413/tcp"
          "51413:51413/udp"
        ];

        environment = {
          VPN_SERVICE_PROVIDER = "protonvpn";
          VPN_TYPE = "wireguard";
          VPN_PORT_FORWARDING = "on";
          VPN_PORT_FORWARDING_PROVIDER = "protonvpn";
          TZ = "UTC";
        };

        environmentFiles = [
          config.sops.secrets."gluetun/env".path
        ];

        volumes = [
          "/var/lib/gluetun:/tmp/gluetun"
        ];

        extraOptions = [
          "--device=/dev/net/tun:/dev/net/tun"
        ];
      };

      transmission = {
        image = "lscr.io/linuxserver/transmission:latest";
        autoStart = true;
        dependsOn = [ "gluetun" ];

        extraOptions = [
          "--net=container:gluetun"
        ];

        environment = {
          PUID = "1000";
          PGID = "1000";
          TZ = "UTC";
        };

        volumes = [
          "/var/lib/transmission/config:/config"
          "/var/lib/transmission/downloads:/downloads"
        ];
      };
    };
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/gluetun 0755 root root -"
    "d /var/lib/transmission/config 0755 1000 1000 -"
    "d /var/lib/transmission/downloads 0755 1000 1000 -"
  ];

  systemd.services.gluetun-transmission-port-sync = {
    description = "Sync Gluetun forwarded port to Transmission";
    after = [ "podman-gluetun.service" "podman-transmission.service" ];
    requires = [ "podman-gluetun.service" "podman-transmission.service" ];
    path = with pkgs; [ curl jq transmission_4 coreutils ];

    script = ''
      PORT=""

      for i in $(seq 1 12); do
        if [ -f /var/lib/gluetun/forwarded_port ]; then
          PORT=$(cat /var/lib/gluetun/forwarded_port)
        fi

        if [ -z "$PORT" ] || [ "$PORT" = "0" ]; then
          PORT=$(curl -s http://127.0.0.1:8000/v1/openvpn/portforwarded 2>/dev/null | jq -r '.port // empty' 2>/dev/null || true)
        fi

        if [ -n "$PORT" ] && [ "$PORT" != "null" ] && [ "$PORT" -gt 0 ] 2>/dev/null; then
          break
        fi

        echo "[Sync Port] Waiting for Gluetun port allocation... (attempt $i/12)"
        sleep 5
      done

      if [ -z "$PORT" ] || [ "$PORT" = "null" ] || [ "$PORT" -eq 0 ] 2>/dev/null; then
        echo "[Sync Port] Error: Port allocation timed out."
        exit 1
      fi

      echo "[Sync Port] Setting Transmission port to $PORT"
      transmission-remote 127.0.0.1:9091 -p "$PORT"
    '';
  };

  systemd.timers.gluetun-transmission-port-sync = {
    description = "Periodically sync Gluetun port to Transmission";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "1m";
      OnUnitActiveSec = "5m";
    };
  };
}
