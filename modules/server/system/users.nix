{ ... }:
{
  users.groups.media = { gid = 995; };

  users.users.grum = {
    isNormalUser = true;
    extraGroups = [ "wheel" "media" "docker" ];
  };

  users.users.jellyfin.extraGroups = [ "media" ];
  users.users.sonarr.extraGroups = [ "media" ];
  users.users.radarr.extraGroups = [ "media" ];
  users.users.transmission.extraGroups = [ "media" ];
}
