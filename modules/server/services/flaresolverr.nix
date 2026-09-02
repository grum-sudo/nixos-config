{ pkgs, ... }:

{
  services.flaresolverr = {
    enable = true;
    port = 8191;
  };

  systemd.services.flaresolverr.serviceConfig = {
    MemoryHigh = "150M";
  };
}
