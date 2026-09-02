{ pkgs, ... }:
{
  environment.variables = {
    TMPDIR = "/mnt/fast/tmp";
    TMP    = "/mnt/fast/tmp";
    TEMP   = "/mnt/fast/tmp";
  };

  services.journald.extraConfig = ''
    Storage=volatile
    RuntimeMaxUse=32M
  '';

  
  services.tailscale.enable = true;
  services.openssh = {
  enable = true;
  settings = {
    PasswordAuthentication = true;
    KbdInteractiveAuthentication = false;
  };
};
}
