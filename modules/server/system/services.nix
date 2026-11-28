{ inputs, pkgs, ... }:
{
  services.tailscale.enable = true;
  services.openssh = {
    enable = true;
    openFirewall = true;
      settings = {
          PasswordAuthentication = true;
          KbdInteractiveAuthentication = false;
      };
  };

users.users.grum.linger = true;


systemd.user.services.distrobox-vscode = {
  wantedBy = [ "default.target" ];
  path = [ "/run/wrappers" pkgs.podman ];
  serviceConfig = {
    Type = "oneshot";
    RemainAfterExit = true;
    ExecStart = "${pkgs.podman}/bin/podman start vscode";
    ExecStartPost = [
      "${pkgs.podman}/bin/podman exec -u 0 vscode mkdir -p /run/sshd"
      "${pkgs.podman}/bin/podman exec -d -u 0 vscode /usr/sbin/sshd -D -e -p 2222"
      "${pkgs.podman}/bin/podman exec -d -u grum vscode bash -lc 'fcc-server >> /tmp/fcc.log 2>&1'"
    ];
    ExecStop = "${pkgs.podman}/bin/podman stop vscode";
  };
};
}
