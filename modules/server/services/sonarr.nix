{ ... }:

{
  services.sonarr = {
    enable = true;
    openFirewall = true;
    group = "media";

    settings = {
      server = {
        bindAddress = "*";
        port = 8989;
        sslPort = 9898;
        enableSsl = false;
        launchBrowser = true;
        apiKey = "41898d8e17e74146b42124dddf9ed1cd";
        authenticationMethod = "Forms";
        authenticationRequired = "Enabled";
        urlBase = "";
        instanceName = "Sonarr";
      };
      log = {
        level = "debug";
        analyticsEnabled = false;
      };
      update = {
        branch = "main";
        mechanism = "external";
      };
    };
  };

  systemd.services.sonarr.serviceConfig = {
    MemoryHigh = "300M";
  };
}
