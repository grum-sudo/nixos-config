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
          "8080:8080/tcp"   
          "6881:6881/tcp"   
          "6881:6881/udp"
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

      qbittorrent = {
        image = "lscr.io/linuxserver/qbittorrent:latest";
        autoStart = true;
        dependsOn = [ "gluetun" ];

        extraOptions = [
          "--net=container:gluetun"
        ];

        environment = {
          PUID = "1000";
          PGID = "995";
          TZ = "Europe/Istanbul";
          WEBUI_PORT = "8080";
        };

        volumes = [
          "/var/lib/qbittorrent/config:/config"
          "/mnt/media/:/mnt/media"
        ];
      };
    };
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/gluetun 0755 root root -"
    "d /var/lib/qbittorrent/config 0755 1000 1000 -"
    "d /var/lib/qbittorrent/downloads 0755 1000 1000 -"
  ];

  systemd.services.gluetun-qbittorrent-port-sync = {
    description = "Sync Gluetun forwarded port to qBittorrent";
    after = [ "podman-gluetun.service" "podman-qbittorrent.service" ];
    requires = [ "podman-gluetun.service" "podman-qbittorrent.service" ];
    path = with pkgs; [ curl jq coreutils ];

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

      echo "[Sync Port] Setting qBittorrent port to $PORT"
      curl -s -X POST "http://127.0.0.1:8080/api/v2/app/setPreferences" -d "json={\"listen_port\": $PORT}"
    '';
  };

  systemd.timers.gluetun-qbittorrent-port-sync = {
    description = "Periodically sync Gluetun port to qBittorrent";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "1m";
      OnUnitActiveSec = "5m";
    };
  };
}
