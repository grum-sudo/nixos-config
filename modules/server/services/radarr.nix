{ ... }:

{
  services.radarr = {
    enable = true;
    openFirewall = true;
    group = "media";

    settings = {
      server = {
        bindAddress = "*";
        port = 7878;
        sslPort = 9898;
        enableSsl = false;
        launchBrowser = true;
        apiKey = "c91ddd1566b3449a9a1599a0f43c6e1f";
        authenticationMethod = "Forms";
        authenticationRequired = "Enabled";
        urlBase = "";
        instanceName = "Radarr";
      };
      log = {
        level = "debug";
        analyticsEnabled = false;
      };
      update = {
        branch = "master";
        mechanism = "external";
      };
    };
  };

  systemd.services.radarr.serviceConfig = {
    MemoryHigh = "250M";
  };
}
