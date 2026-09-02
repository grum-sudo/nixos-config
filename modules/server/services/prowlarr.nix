{ ... }:

{
  services.prowlarr = {
    enable = true;
    openFirewall = true;
    settings = {
      server = {
        bindAddress = "*";
        port = 9696;
        sslPort = 6969;
        enableSsl = false;
        launchBrowser = true;
        apiKey = "075291afe66747eba47b86e28095f58b";
        authenticationMethod = "Forms";
        authenticationRequired = "Enabled";
        urlBase = "";
        instanceName = "Prowlarr";
      };
      log = {
        level = "debug";
      };
      update = {
        branch = "master";
        mechanism = "external";
      };
    };
  };

  systemd.services.prowlarr.serviceConfig = {
    MemoryHigh = "200M";
  };
}
