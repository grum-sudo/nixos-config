{ pkgs, ... }:
{
  services.tailscale.enable = true;
  services.openssh = {
  enable = true;
  settings = {
    PasswordAuthentication = true;
    KbdInteractiveAuthentication = false;
  };
};
}
