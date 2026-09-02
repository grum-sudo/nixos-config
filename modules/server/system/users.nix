{ ... }:
{
  users.groups.media = { gid = 995; };

  users.users.grum = {
    isNormalUser = true;
    extraGroups = [ "wheel" "media" "docker" ];
  };

}
