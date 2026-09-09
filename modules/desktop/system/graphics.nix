{ config, ... }: {
	services.xserver.videoDrivers = [ "nvidia" ];
	 
	hardware.graphics = {
  	enable = true;
 	  enable32Bit = true;
	};

	hardware.nvidia = {
		modesetting.enable = true;
		open = false;
		nvidiaSettings = true;
		package = config.boot.kernelPackages.nvidiaPackages.stable;
	};

	environment.variables = {
  GBM_BACKEND = "nvidia-drm";
  __GLX_VENDOR_LIBRARY_NAME = "nvidia";
  WLR_NO_HARDWARE_CURSORS = "1";
};
}
