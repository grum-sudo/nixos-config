{ config, lib, pkgs, ...}:
{
services.greetd = {
  enable = true;
  settings = {
    default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd /run/current-system/sw/bin/start-hyprland --theme 'border=#88C0D0;text=#D8DEE9;prompt=#88C0D0;time=#88C0D0;action=#D8DEE9;button=#4C566A'";
      user = "greeter";
    };
  };
};

services.keyd = {
  enable = true;
  keyboards.default = {
    ids = [ "*" ];
    settings = {
      main = {
	capslock = "overload(control, esc)";
      };
    };
  };
};

services.pulseaudio.enable = false;
services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
};

services.libinput.enable = true;

}
